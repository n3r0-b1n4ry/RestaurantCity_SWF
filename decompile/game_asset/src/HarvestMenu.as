package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2292")]
   public dynamic class HarvestMenu extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var tf_title:TextField;
      
      public var mc_rarity:StarRating;
      
      public var mc_icon:MovieClip;
      
      public var mc_tick:ButtonOk;
      
      public function HarvestMenu()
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

