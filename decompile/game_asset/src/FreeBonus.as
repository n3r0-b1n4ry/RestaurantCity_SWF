package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2317")]
   public dynamic class FreeBonus extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var tf_title:TextField;
      
      public var mc_rarity:StarRating;
      
      public var mc_icon:MovieClip;
      
      public var mc_tick:ButtonOk;
      
      public function FreeBonus()
      {
         super();
         addFrameScript(38,frame39);
      }
      
      internal function frame39() : *
      {
         stop();
      }
   }
}

