var nbOptions = 8;
var angleStart = -360;

// jquery rotate animation
function rotate(li,d) {
    $({d:angleStart}).animate({d:d}, {
        step: function(now) {
            $(li)
               .css({ transform: 'rotate('+now+'deg)' })
               .find('label')
                  .css({ transform: 'rotate('+(-now)+'deg)' });
        }, duration: 0
    });
}

// show / hide the options
function toggleOptions(s) {
    $(s).toggleClass('open');
    var li = $(s).find('li');
    var deg = $(s).hasClass('half') ? 180/(li.length-1) : 360/li.length;
    for(var i=0; i<li.length; i++) {
        var d = $(s).hasClass('half') ? (i*deg)-90 : i*deg;
        $(s).hasClass('open') ? rotate(li[i],d) : rotate(li[i],angleStart);
    }
}



function activatePage(pageId, slide){
 //alert("Open "+ slide);
 var id="" + slide +' .selector';
 toggleOptions(id);
}

/*
$('.selector').find('input').click(function(e) {
    //toggleOptions($(this).parent());
	if( $(this).attr('checked')){
		alert("checked.."+ $(this).attr('id') );
	}
});*/

//setTimeout(function() { toggleOptions('.selector'); }, 100);