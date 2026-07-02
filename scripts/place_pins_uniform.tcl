########################################################################
# Uniform IO Pin Placement (Corrected - OpenROAD Standard TCL)
########################################################################

set hor_layer metal3 
set ver_layer metal2 

set pin_w 1.0
set pin_h 2.0
set margin 20.0

#-------------------------------------------------------
# 1. Lấy tọa độ Die an toàn thông qua OpenDB (odb)
#-------------------------------------------------------
set block [ord::get_db_block]
set die_rect [$block getDieArea]
set dbu [[ord::get_db_tech] getDbUnitsPerMicron]

set lx [expr {[$die_rect xMin] / double($dbu)}]
set ly [expr {[$die_rect yMin] / double($dbu)}]
set ux [expr {[$die_rect xMax] / double($dbu)}]
set uy [expr {[$die_rect yMax] / double($dbu)}]

set width  [expr {$ux - $lx}]
set height [expr {$uy - $ly}]

#-------------------------------------------------------
# 2. Get all ports
#-------------------------------------------------------
set ports_list {}
# Dùng foreach của Tcl thay vì foreach_in_collection
foreach p [get_ports] {
    lappend ports_list [get_name $p]
}
# Sắp xếp lại danh sách tên pin theo thứ tự alphabet
set ports [lsort $ports_list]
set n [llength $ports]

puts "Total ports = $n"

if {$n == 0} {
    puts "Error: No ports found to place!"
} else {
    set ntop    [expr {$n / 4}]
    set nbottom [expr {$n / 4}]
    set nleft   [expr {$n / 4}]
    set nright  [expr {$n - $ntop - $nbottom - $nleft}]

    set idx 0

    #########################################################
    # TOP
    #########################################################
    if {$ntop > 0} {
        set step [expr {($width - 2 * $margin) / ($ntop + 1)}]
        for {set i 1} {$i <= $ntop} {incr i} {
            set pin [lindex $ports $idx]
            set x [expr {$lx + $margin + $i * $step}]
            place_pin -pin_name $pin -layer $ver_layer -location "$x $uy" -pin_size "$pin_w $pin_h" -force_to_die_boundary
            incr idx
        }
    }

    #########################################################
    # BOTTOM
    #########################################################
    if {$nbottom > 0} {
        set step [expr {($width - 2 * $margin) / ($nbottom + 1)}]
        for {set i 1} {$i <= $nbottom} {incr i} {
            set pin [lindex $ports $idx]
            set x [expr {$lx + $margin + $i * $step}]
            place_pin -pin_name $pin -layer $ver_layer -location "$x $ly" -pin_size "$pin_w $pin_h" -force_to_die_boundary
            incr idx
        }
    }

    #########################################################
    # LEFT
    #########################################################
    if {$nleft > 0} {
        set step [expr {($height - 2 * $margin) / ($nleft + 1)}]
        for {set i 1} {$i <= $nleft} {incr i} {
            set pin [lindex $ports $idx]
            set y [expr {$ly + $margin + $i * $step}]
            place_pin -pin_name $pin -layer $hor_layer -location "$lx $y" -pin_size "$pin_h $pin_w" -force_to_die_boundary
            incr idx
        }
    }

    #########################################################
    # RIGHT
    #########################################################
    if {$nright > 0} {
        set step [expr {($height - 2 * $margin) / ($nright + 1)}]
        for {set i 1} {$i <= $nright} {incr i} {
            set pin [lindex $ports $idx]
            set y [expr {$ly + $margin + $i * $step}]
            place_pin -pin_name $pin -layer $hor_layer -location "$ux $y" -pin_size "$pin_h $pin_w" -force_to_die_boundary
            incr idx
        }
    }

    puts "Finished placing $n IO pins."
}
