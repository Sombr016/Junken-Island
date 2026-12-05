/// @function get_unique_numbers
/// @param {real}    n        How many numbers needed
/// @param {real}    min      Minimum number
/// @param {real}    max      Maximum number
/// @description Returns an array of unique random numbers between min and max
function scr_getUniqueNumbers(n, min, max){
    var ret = [];
    var unique, num;
    if( max - min < n){
        show_debug_message("Not enough unique numbers to choose from.");
		n = max - min - 1;
    }
    repeat( n){
        do{
            unique = true;
            num = irandom_range( min, max);
            for( var i = 0; i < array_length( ret); ++i){
                if( num == ret[i]){
                    unique = false;
                    break;
                }
            }
        }until( unique);
        array_push( ret, num);
    }
    return ret;
}