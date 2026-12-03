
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
	
	
	/* Tootltipser init
	$('.tooltip').tooltipster({
		 theme: 'tooltipster-punk',
		 contentAsHTML:true
	});*/
	
	//Home page Anim
	$('#ldp div').each(function(i) {
			$(this).delay((i++) * 500).fadeTo(1000, 1); })
			
	/*
	$('.selector button').click(function(e) {
    toggleOptions($(this).parent());
	});
	
	$('#c1').riModal();
		$('#c2').riModal();
		$('#c3').riModal();
		$('#c4').riModal();
		$('#c5').riModal();
	*/
	
	/*
		var x = 1;
	$('#IC .button').click(function(evt){
		//var x= 0;
		var dId = 1;
		var pId = $(this).data('id');
		
		
		$('#IC [data-id="' + 1 + '"]').removeClass('active');
		$('#IC [data-id="' + 2 + '"]').removeClass('active');
		$('#IC [data-id="' + 3 + '"]').removeClass('active');
		$('#IC [data-id="' + 4 + '"]').removeClass('active');
		
		$('#IC [data-id="' + pId + '"]').addClass('active');
		$('#nav-content [data-id="' + pId + '"]').addClass('view');
		
		if(x == pId ){
				return;	
		}
		
		//alert(": " + x +"x < pID"+ pId +" : ");
			
		if(x < pId){
			$('#nav-content [data-id="' + pId + '"]').css({ "left": "1216px"})
			$('#nav-content [data-id="' + pId + '"],#nav-content [data-id="' + x + '"]').animate({ "left": "-=95%" }, "slow");
		}else{
			$('#nav-content [data-id="' + pId + '"]').css({ "left": "-1216px"})
			$('#nav-content [data-id="' + pId + '"], #nav-content [data-id="' + x + '"]').animate({ "left": "+=95%" }, "slow");
		}
		//var p = $('#nav-content [data-id="' + pId + '"]').position();
		//alert("pos"+ p.left);
			
		x = pId;
			
		
	});
	
*/
	
	var global;
	var myPro;
	// 
	$("#blocks-products .state-btn").click(function(evt) {
		$("#blocks-products").removeClass("state-visible");
		$("#page-products").removeClass("state-detail");
		$("#product-details").removeClass("state-visible");			
		$("#page-products").addClass("state-detail");
		$("#product-details").addClass("state-visible");
		
		var proId = $(this).data("product");
		global = proId;	
		
		var btnClick = $(this).data("id");
		myPro= btnClick;
		
		
		$('#product-details [data-id="' + myPro + '"]').addClass('state-active');
		$('#product-details [data-id="' + myPro + '"]').css("display","block");
		//alert(myPro);
	});

	$( "#product-details-nav .state-btn").click(function(evt) {
		
		if($(this).data("id")== "btn-back"){
			$("#blocks-products").addClass("state-visible");
			$("#page-products").removeClass("state-detail");
			$("#product-details").removeClass("state-visible");
			$("#product-details").removeClass("state-active");
			
			$('#product-details [data-id="' + myPro + '"]').removeClass('state-active');
			$('#product-details [data-id="' + myPro + '"]').css("display","none");
			
			//alert(global);	
		}else if($(this).data("id")== "btn-prev"){
			
			if(myPro <= 1){
				//alert("end");
			}else{
				var $currVal  = myPro--;
				var $prevVal = $currVal--;
				$('#product-details [data-id="' + $prevVal + '"]').removeClass('state-active');
				$('#product-details [data-id="' + $currVal + '"]').addClass('state-active');
				//alert(currentVal);
			}
			
		}else if($(this).data("id")== "btn-next"){
			
			if(myPro >= 14){
				//alert("end");
			}else{
				var $currVal  = myPro++;
				var $prevVal = $currVal++;
				$('#product-details [data-id="' + $prevVal + '"]').removeClass('state-active');
				$('#product-details [data-id="' + $currVal + '"]').addClass('state-active');
				//alert(currentVal);
			}
		}
	});
	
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