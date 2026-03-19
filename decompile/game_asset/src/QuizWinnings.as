package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2322")]
   public dynamic class QuizWinnings extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var tf_title:TextField;
      
      public var mc_rarity:StarRating;
      
      public var mc_icon:MovieClip;
      
      public var mc_tick:ButtonOk;
      
      public function QuizWinnings()
      {
         super();
         addFrameScript(0,frame1,39,frame40);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame40() : *
      {
         stop();
      }
   }
}

