Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462212;
	b=vNyLOvKsimqzoe90ZIYRsJwOr3V32J9aqix99W+bX0yg/7LeB4aK3VDMyldGhKQdMGT1
	 1e3lNR9b5LNPY8BOo4RK4T8ObY1VlWKScmLn2xbwRAKCSZKrwR9ybnhAZz+y34oHYNxOK
	 y4mh9SATRFXMIjFgeSm6SqQGkYYVoFRVu3gPBapbvd4KrnztIQRP0iS88mShh2csh5fFz
	 hMIw6Zwgsi6Iv2qzVF6u0ttopSx8GBgjfEQoUpkR+f8E+fREtBwIXx0tD0FaQz5QiyqUu
	 VkZ/lUBgQ/4r5nTkOsIoeBdXiw50IP7buy1j/olWSZUCUIQ2FQ7iKHH3uTrK9gCl1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462212;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=XvaBZWXMFm8GZ5YNVxxlovimFEEUIwgN0Y1xfPf0NaI=;
	b=LWrcPi+7yl8ZekrkezVnQStFfwvLnCONGum1umndVbnPKKrJJB4WpiP335/UAGFWj9G5
	 LWpeg/bVrh2l899txayJkjxmz2L3oe/EDjB2RsA3fDxTEl9KRU4ZRyb6mrDSX/zHwcgyW
	 IzKiGAEQ05x5ka9sVNWk5+QSp0D8Ueh54/bc0UegI6DRmmBTWm+ZZov2wewFCl+EOtRJy
	 HqQVrvH4WofCfrx161li3la9BvFnjaEXNsKJhau/knD/HuxUwzR7XR8FmsW0KcZI/ic2z
	 4LF3jZFcLcDHs7+FV11hhqpWwSMLAO6dPkC5Hjw8BtHG8TCgsyqENAjxUHhrb9yLV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJc2jo+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1640606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJc2jo+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613731F000D9;
	Mon, 28 Dec 2026 12:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462211;
	bh=XvaBZWXMFm8GZ5YNVxxlovimFEEUIwgN0Y1xfPf0NaI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SJc2jo+i4LzfoQUSnniZfkzSqACJsmbxVfXGCdTxQljcNRJKhC4tRcre3fbsU/fyn
	 poLug4vci2sPVfIuMBhlrFjO99hjH2qICx9YhtrOSbCjqJdtFw7eWfVxD5JKwS7PQJ
	 3dYVUe/y8dT1vM4XN7vC4Lc6EDzrWCshYKWfvMhaprQF0KgsX16onFOQeluSuQd9UP
	 QAWjA7WaYQkZXs7xU6ChNqiPU0cmSxkLfqy38oUflx/4t+dO64nODeuNy8fX5wJlth
	 WzVkKkxFy8gnrlSDzWYRyCtNHWHXGYBYE//O89jqabt0tBvDeWwUMlB1Aufl6CSB5J
	 N1GpWNJmB5wRw==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chris Jean <gaarai@gaarai.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
Date: Mon, 28 Dec 2026 13:50:06 +0100
Message-Id: <179846220666.103090.17846600133109144060.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-26 11:33 -0600, Chris Jean wrote:
> Add a vendor prefix for Aislpc. The R36Max handheld game console is
> sold under this name ("AISLPC R36MAX" in its sales listings); the
> device itself and its box name no manufacturer.
> 
> This patch was prepared with an AI coding assistant (Claude Code,
> Claude Opus 5.5); see the cover letter.

This does not belong to commit msg, but changelog.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
