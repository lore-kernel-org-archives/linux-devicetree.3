Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829621;
	b=n+Qa9QsMORiKqmYegEeYYFjuWaaQAI8Ss37C5kYObgIuAHNduEPLQRR/POhFmSf69Oqx
	 fSG2vq0wl0s3PaT10Dp06T4w31Tx8O8kdXkzuL1wmuZrRxazu1mZpGq1J8KX5qQJZ2t/E
	 i+xMYYiPdD09fGl2Dj2QPxKnIoj+m1TjldFsu/fgciIvVA5Jj8A0S7Wtx4ts817/VLcef
	 1WrtPaeT35VSGmGZe1uC5fcmGyNKmMU2foCZhlr6+VQNbLiGTEbFosHY/7MbLCb0sI0CV
	 4x/1IsJuyui+tusooBoNGSr4aqjFA65yVncJXROYFypJbbN6CKxHOA0LnK1dXQuGm5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
	b=gYia5pVxj+mSxjkSOWtyAxNcMafyrPSw11Zoop7h+f5XKlr/oSLdQrF5l0Ur3uORCEsf
	 kFKD1GppKRod8kP7II3C/has3zEHG978b2Lgy4ZIXCGQ/6BlkNuOcWUr/22u6RT8j4pUL
	 90djJr7k8/UKx2cFDA1ad2GA4ZrWYcjn5CBxrF/q5hIbChwyq547eoJNb1TuxtbV6qKAg
	 B4smPDeUzCaa7o1lc3eyT/44H8AX+OuHi9QuALZxlXDoxlfzwkSMYVcCQlb7sPz/xPvxk
	 ZXo2i0vTHpPgRCTflKdfuIVw9xEASEcjkwcP4H6+b2+llM0q4G3LhlgPrPA2tv1CXSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04AD606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso1627488a12.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=kGbrLBv9cq/dnDgLl5dtyDSItHXa/LWHRhjcQ+NrWIg2kOUXg8ginvNtGBE3uPpKfD
         uu27pOzPdEWPm6DjFJts2kHLVCL+btzGtKwxDJNWcfRABt7WQEeNyyySFcAagon033IR
         8iRBw4l1IJkEmsWckKRSa54Q1+x2oX1Ag0H52YJWLAft+jyuWqEScASr4eLh5i1ZWLZ2
         ZOR5xRaaGmAUG1Jn/HNBfIilzo/7hOAF/Nz76hQYtVVl3KDCBDuMlH6Ldn3nA2d3dvIc
         IaTm+iEv+gKxbSR7OF5KaxXW3OOsrKCxCcLM+WidecpwdqPYDnL5BpIAOl59QyyAlosK
         TOuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=2bn8z4E7otiJCH81F5AhWLJHi5eVUyP4enMTCGm6z1c=;
        b=SgF1nn11ezzJgIob6Qx6pqv+66N20g4vCpX40bzrIUdrrLK5rN+8X46OBYR0hPP8Mn
         vVlzsfJT8hWTvgmlOvs4FQA3V6eG0TRb9T/4I90sCCHGL/fpBstjbhYVGbB9twUTghOl
         r+3IBJF2HpjqODnYvJfdu4DIZ7AFTRfYsSRZ4hlvzlj1kEl/C7kcwjorfkjiqkEYCQkv
         9OrU4xoREPHSJLzKOWTLTLpaVZxxL0w/WaxgyWhis76HCF7ZGfApulJtJ7dpk995ygOJ
         QQlj5PWu01/3mjCYhwu/L8Ytxo3gsuo8r3Qarr8/P1XvCiVnz2DAdwiR32HRrFvBkI4/
         vbAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=V++xSQ5AOUOnRtDX9cebad593MSM9HpalSr9NT+IbUFNj7sL09lqkOK6nEOieP/XVn
         QqxpRHsuRUfhXTL/xmX/+qAyscCl+WIQIcLLAM4QZXvoRdobFIsQVl16OBKXalEVqyhv
         3W5LqnV6lED7LGljj8EI3w8jEIYnx7Aelel5GTNjw8sqncWrscEoyc9pajjolpenNyUh
         +DhgMi75RCt9SrRHhaJO5q3i9ivbBolosK3qSt+QYeZYxxbOPmZfRW7TU/toDQHqvh1M
         Gwnt71bTaraCvIALni8DY3P3IT38ejmt0JNwLt+MC/JCUik1vcYxRAZElE9Ql1OF4VC7
         xbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=U6sy91lsK0SljBSP0JxoJFuyZF1yJD+z4mbyovQrvbsqdAJOmZAiPEFqCw34ztjf2t
         DrEg+gxQqWr9KPaF/G5+mrCrDWP//ggBvc8NbApPAvtAaBgQGW7jhuLeAF41XRS+o6Jr
         WhPcOTDtRR9jKbeXH6vYsjpXwy0v2ISr3ax4Oq2nDlBN3L3Sa8OCfPYfeM2aBNnPPOHr
         3Tzv49PKgPkWO49EOJjoGcIalQxIroPycv76UkMuj5Uv+88Aokg8H2R8fJchyGhjw9gw
         co4EYeNIYrnlIme9QfWz+tcDIdGAiSgMDwRE4CGSQ9XmI5oUlo4mpNvaDKaiHoIYwzZk
         2yHg==
X-Forwarded-Encrypted: i=1; AL+hErFLmYUIUDb8RSFiMDGy4A7SvphDH1PANL5hMyT8DPEyrsoL71mgy/BBOr1tXUNqoPLEFyAD9uy31XMl@vger.kernel.org
X-Gm-Message-State: AB4q+uEGmcp2ogCYVF6DlQDIDU+vvSKi997yFrOczOfwk0JtUGVLl+Iq
	BxBhPUBTkOSggVwe8JWZCpVDpCbDBEGnlaYUrZvwihgCLDC3F1fEW+oVvcbYqYq8qkQzmEPYJJ1
	+ux7DVqWqdYfCCcLlzm4+I/bPoNBOqxs=
X-Gm-Gg: AZFdTZddPlItph93oHs+H3Yz+7uNMOe8wSL7K65eKjZaiarbpYDCoSZQDo0i8C91d+R
	PlYbzJIaxiIgT870UYgCclBlPP8pDlLA8VrqncipkPgi5pOD8HoZG0FvJJ09IlW3ACfIndPY5Y6
	Srt1D+MkBcHEwSAww5pCtGozwSiHtE3IjuoaQXsM2qS10XaKU83tU0axLDD9IQ+5xHVTubOCplO
	KbrAk+GRffIyELcqOmvcpq0mxjOOteluSo4ejM/MwtlMZFALOJsT+1Zwk4+IQfEhZA3v3ngD75G
	lKPmH4Zl1ZpchM+0kPUP6lGM+kX8xVNqHo45SFRw1V0UOyTMyhcvI/tZFieVjAiUZA6ZQYQiWLk
	2MhpECcTDQRr9PQLXSr6zb6R/1zpJGfZ13W4UTtYOs8Cuwo44hbxEz5y9qE9tz8TI6JhenXztEL
	JskqQI6M04+Qae4Ps6cyUGM+FwOI1gVk1Q5DeGma6XEckD7QJfb5Hp6eo4Zv4PfyjAlFcEpg==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc
