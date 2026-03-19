package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol206")]
   public dynamic class WindowInside11 extends MovieClip
   {
      
      public var wall:Boolean;
      
      public function WindowInside11()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         wall = true;
      }
   }
}

