puts "======================================="
puts "         CREATE PG"
puts "======================================="

set_voltage_domain -name Core -ground VSS -power VDD
define_pdn_grid -name core_grid -voltage_domains Core

add_pdn_stripe -grid core_grid -layer metal1 -width 0.48 -followpins

# CHINH: giam pitch metal2/3 tu 28 xuong 20
# 280/20 = 14 khoang => them 4 stripe moi
# phủ kin ca vung ben phai
add_pdn_stripe -grid core_grid -layer metal2 \
    -width 0.6 -pitch 34.7 -spacing 1.0 -offset 0.0 \
    -extend_to_core_ring

add_pdn_stripe -grid core_grid -layer metal3 \
    -width 0.8 -pitch 37.5 -spacing 1.5 -offset 8.0 \
    -extend_to_core_ring

# CHINH: giam pitch metal4/5/6 tu 56 xuong 40
# 280/40 = 7 khoang => phu deu hon
add_pdn_stripe -grid core_grid -layer metal4 \
    -width 0.8 -pitch 43.5 -spacing 1.5 -offset 7.0 \
    -extend_to_core_ring

add_pdn_stripe -grid core_grid -layer metal5 \
    -width 2.0 -pitch 52.4 -spacing 4.0 -offset 5.0 \
    -extend_to_core_ring

add_pdn_stripe -grid core_grid -layer metal6 \
    -width 2.0 -pitch 52.4 -spacing 4.0 -offset 5.0 \
    -extend_to_core_ring

add_pdn_connect -grid core_grid -layers {metal1 metal2}
add_pdn_connect -grid core_grid -layers {metal2 metal3}
add_pdn_connect -grid core_grid -layers {metal3 metal4}
add_pdn_connect -grid core_grid -layers {metal4 metal5}
add_pdn_connect -grid core_grid -layers {metal5 metal6}

#======================================
# MACRO GRID - them stripe de phu PG vao macro
#======================================
define_pdn_grid \
    -name            macro_grid \
    -voltage_domains Core \
    -macro \
    -instances       {dmem.dmem0 dmem.dmem1 dmem.dmem2 dmem.dmem3} \
    -halo            {1.5 1.5 1.5 1.5} \
    -orient          {R0 R180 MX MY}

# Dong bo pitch voi core_grid de mesh lien tuc
#add_pdn_stripe -grid macro_grid -layer metal4 -width 0.8 -pitch 40.0 -spacing 1.5 -offset 0.0

add_pdn_connect -grid macro_grid -layers {metal3 metal4}
add_pdn_connect -grid macro_grid -layers {metal4 metal5}
add_pdn_connect -grid macro_grid -layers {metal5 metal6}

pdngen

puts "========== CREATE PG DONE =========="
