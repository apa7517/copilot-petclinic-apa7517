package InventoryManagement;

use v5.40;
use strict;
use warnings;

## 1. Create a new inventory using the items
# Modify the `InventoryManagement::create_inventory` subroutine, which take
# s an array reference of items as an argument, to return a newly created i
# nventory hash reference, with keys being the item names and values being
# the quantity.
sub create_inventory ($items) {
    my %inventory;
    for my $name (@$items) {
        $inventory{$name} = ($inventory{$name} // 0) + 1;
    }
    return \%inventory;
}


## 2. Add to the inventory using the items
# Modify the `InventoryManagement::add_items` subroutine, which takes an in
# ventory hash reference and an item array reference as arguments, to retur
# n a hash reference with the items added to the inventory.
sub add_items ($inventory, $items) {
    for my $name (@$items) {
        $inventory->{$name} = ($inventory->{$name} // 0) + 1;
    }
    return $inventory;
}

## 3. Remove the items from the inventory
# Modify the `InventoryManagement::remove_items` subroutine, which takes an
#  inventory hash reference and an item array reference as arguments, to re
# turn a hash reference with the items removed from the inventory.
# Item quantities should not go below zero.
sub remove_items ($inventory, $items) {
    for my $name (@$items) {
        next unless exists $inventory->{$name};     # ignore unknown items
        $inventory->{$name}-- if $inventory->{$name} > 0;
    }
    return $inventory;
}


## 4. Delete the item completely from the inventory
# Modify the `InventoryManagement::delete_item` subroutine, which takes an
# inventory hash reference and an item name as arguments, to return a hash
# reference with the item deleted from the inventory completely.
sub delete_item ( $inventory, $item ) {
    delete $inventory->{$item};
    return $inventory;
}

1;
