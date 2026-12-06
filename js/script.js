var answers = $(".answer");
var submitButton = $("#submitButton");
var retryButton = $("#retryButton");
var quizQuestions = $(".quizQuestion");
var results = $(".result");

function highlightSelected() {
  var answerDiv = $(this);
  // Làm mờ và bỏ chọn các đáp án khác trong cùng câu hỏi
  answerDiv.siblings().addClass("muted");
  answerDiv.siblings().removeClass("selected");
  // Chọn đáp án vừa bấm (đã sửa: trước đây viết nhầm thành siblings())
  answerDiv.addClass("selected");
  answerDiv.removeClass("muted");
}
answers.on("click", highlightSelected);

function submitAnswers() {
  var aCount = $(".selected[data-value='A']").length;
  var bCount = $(".selected[data-value='B']").length;
  var cCount = $(".selected[data-value='C']").length;
  var dCount = $(".selected[data-value='D']").length;

  if (aCount > 1) {
    $("#a-personality").show();
  } else if (bCount > 1) {
    $("#b-personality").show();
  } else if (cCount > 1) {
    $("#c-personality").show();
  } else if (dCount > 1) {
    $("#d-personality").show();
  } else {
    $("#no-personality").show();
  }

  quizQuestions.hide();
  retryButton.show();
  submitButton.hide();
}
submitButton.on("click", submitAnswers);

function resetPage() {
  quizQuestions.show();
  answers.removeClass("muted");
  answers.removeClass("selected");
  submitButton.show();
  retryButton.hide();
  results.hide();
}
retryButton.on("click", resetPage);
