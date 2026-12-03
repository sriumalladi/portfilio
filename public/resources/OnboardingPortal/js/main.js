
jQuery(document).ready( function($) {

	if( $.fn.fsvs ) {
		var slider = $.fn.fsvs({
			speed : 1000,
			nthClasses : 4,
			mouseDragEvents : false,
			afterSlide:slideCallBack
			
		});
	}

	if( $.fn.flare ) {
		var flares = $('.flare').flare();
		for( var flare in flares ) {
			//flares[flare].reset();
		}
	}

	var sectionHeight = $('#fsvs-body > .slide:eq(0)').height();
	$('#fsvs-body > .slide').each( function(){
		var section = $(this),
			item = $('.item', section ),
			demo = $('.demo', section ),
			itemHeight = item.outerHeight(),
			demoHeight = demo.outerHeight();
		item.css({
			marginTop : ( ( sectionHeight - itemHeight ) / 2 ) + 'px'
		});
		demo.css({
			marginTop : ( ( sectionHeight - demoHeight ) / 2 ) + 'px'
		});

	});
	

	$(window).load(function(){
		$('#mainHeader').addClass('stuck');
		$('#mainlogo').addClass('mainlogoAni');
		//$('#mainlogo').css({'background-image':'url(pics/cvg-icon-green.png)'});
	});
	
	
	// Tootltipser init
	$('.tooltip').tooltipster({
		 theme: 'tooltipster-punk',
		 contentAsHTML:true
	});
	
	//Home page Anim
	$('#ldp div').each(function(i) {
			$(this).delay((i++) * 500).fadeTo(1000, 1); })
			
	
	$('.selector button').click(function(e) {
    toggleOptions($(this).parent());
	});
	
	/*$('#c1').riModal();
		$('#c2').riModal();
		$('#c3').riModal();
		$('#c4').riModal();
		$('#c5').riModal();
	*/
});


function slideCallBack(slideNo){
 //alert ("slideNo" + slideNo);
	if (slideNo <= 0) {
        $('#mainHeader').addClass('stuck');
		$('#mainHeader').css('top', '-100px');
		$('#mainHeader').addClass('mainlogoAni');		
		//$('#mainlogo').css({'background-image':'url(pics/cvg-icon-green.svg)'});
		//$('#subNav').css({'margin-left':'200px'});
		//$('#subNav a').css({'color':'#56565A'});
		 //$('.stuck').css('position', 'fixed');
		//$('#mainHeader').css('top', '0px');
		//$('#mainHeader').css('position', 'relative');
		//$('#target').css('top', '-10px');
		//$('#target').css('position', 'fixed');
    } else {
        $('#mainHeader').removeClass('stuck');
		$('#mainHeader').css('top', '0px');
		$('#mainHeader').removeClass('mainlogoAni');
		$('#mainHeader').addClass('mainlogoAni');
		//$('#mainlogo').css({'background-image':'url(images/cvg-icon.svg)'});
		//$('#subNav').css({'margin-left':'0px'});
		//$('#subNav a').css({'color':'#fff'});
		//$('.stuck').css('display', 'none');
		//$('#target').css('position', 'relative');
		//$('#target').css('top', '30px');
    }
}