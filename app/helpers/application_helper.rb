module ApplicationHelper
  # One item in the AdminLTE sidebar. Highlights itself when you're anywhere in that section.
  def sidebar_link(label, path, icon)
    active = if path == root_path
      current_page?(root_path) || current_page?("/welcome")
    else
      request.path.start_with?(path)
    end

    tag.li(class: "nav-item") do
      link_to path, class: ["nav-link", ("active" if active)] do
        tag.i(class: "nav-icon bi #{icon}") + tag.p(label)
      end
    end
  end

  # Page title + optional subtitle on the left, optional buttons on the right.
  # Also sets the browser tab title.
  def page_header(title, subtitle = nil, &actions)
    content_for(:title, title) unless content_for?(:title)

    heading = tag.div do
      safe_join([tag.h3(title, class: "mb-0"), (tag.div(subtitle, class: "text-muted") if subtitle)].compact)
    end
    buttons = tag.div(capture(&actions), class: "d-flex flex-wrap gap-2") if actions

    tag.div(safe_join([heading, buttons].compact), class: "d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4")
  end

  # 0.25 -> "25%", 0.125 -> "12.5%"
  def percentage(weight)
    number_to_percentage(weight * 100, precision: 1, strip_insignificant_zeros: true)
  end
end
