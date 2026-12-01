Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=lQfGnnQEmfsBgm/HB5uCkamo5pk441NBSTJNYaT+HFzzlN8C5H8yYbYCJHpCZAxeC4Zh
	 Uz3Zze3qKvBFL3mPxfyBWLKbBxT5ogL7Ke3c06rExhamjPeSJqnJkqyNTrn1maOsqKHyd
	 aNhTGz3nKFNxXaJQBxYUEsp0XHRfcXJw6qXpBT7b3cbMWjD0xxcYw2W2DFkp42E6/hVcz
	 0YsKUPweTDKrm/tkOQaZcjQmWASlcCiQNqT0GirZ9G3aushDil3x8X3jT2DEERoazlLBa
	 yje/eUhS8GkzayS/IXYsY19FlC1b59wlf6iY9uqXlSygUFOr/VJySTlF2EqNOJDvD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
	b=j9Q7LzhGXMo9pfaB7zPHMYEAUE3OK+uPDj4qalOWiCN4SxM4Rnh6U6nYGko68zFnU8D4
	 YkWAO8WOfwKwiLuxCbBH3puCfmnj2i477zAogLGKmleq/Tr5Acpd/svNUz2ixSll6XZ/+
	 RSd+ixg1IupmlPpQYC0Jyl+/KI6FHT1oBoeFg0larzKzbyUOJiYs2rx+cBuHzrZTVz8JX
	 vV+0pMtldZU4l9D0bjzfMvylMT2+/p5lUrrQWSQl67vzMbRR3h/lRXkkIfKKfYJkPxi5G
	 TEzzgtCO7dASkOeEJORguRAErnMEmiXE2AbinRXNvUy32AnDUrMes2/L2aC7SDG2bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37498606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37498606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso8876234f8f.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114380; x=1796719180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=RlBb8RW0TKa2XRP2fMTfHeuAlWEkhhU4ZA7G/k+/2BITXzPuivE2/6NQFuSSIFM05A
         mIUuZi4Q8c8llCF+XM5e4s0XaX4dUDl/VmnW9LDlMQdiZZjlUZb9GgfTL8Hqv+ER2zwo
         SYu+eY4omcNVlCEGjtQHW+Y2JdDuORKFDWhB0BfawgQCmxTB8Ra53s4/VqHzoeV2fIyv
         Bl+JqbqoQAE7jbj/tQUbeOmOjccXFO5LSEC2fPqq2m6zvnKEV8Ipv2OSlpzD9AW6jxXk
         UGdBDirV20cX3Yf9LMfDYRZZU6pgHiyvV7Ga25KDs1tjSmKonnEkJ8K6Z3eP6g2BBYgD
         sh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114380; x=1796719180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=DsdZVpsDfi3EbjkBaYk6NvSTE079WyXOLDQN0AYu6NTELpd4gR4/eRS10kzq/hV/p4
         PO/26oCI+SeuP3/xuoBE0Ms2zWgZcmzdaO5thIW8CIjzrJOachOx/UMSy35Yf1LCivDi
         HhoBe8hBag6pVq6jFp7P0myRj3oVBb713sL6eBXLywBLrT5L7v8N+lVZEYedOECOQinF
         tGY+jJUWnaKD6Ah/FtBZAvdJSgryZ7WYTj0LYTyVDGff2R0sxJVyt5tA7rrBqyys/mV8
         gcSzwsBRCAPutWSLCrhrJEIDIXxLU/zPoWmlB5c0gaFPaCAERr5T1Ehgbvr0ynNJNhhI
         P8aA==
X-Forwarded-Encrypted: i=1; AL+hErH/mU3tu7cqWn0EeOFPrle+AnYxhWz8z3U6T3AoDauLhJonp0wA0zJ7aApjPf1s9yqh8UVgzXSCkJ7w@vger.kernel.org
X-Gm-Message-State: APuU4Z+5vajdXi0CJSV5ld/T59q0sW24yriCMkK0/aJkGFk81pdFYm1F
	zQMbRz4IcXkU8IMkpEcYPfBdOGNRx6eoYvYpr7/RXM1rj2zyVAeEdAIU6OaRK9udw+M=
X-Gm-Gg: AZFdTZfl3Q7r+V8EvimXxzNgS0P7VS7YmZmY6EDWZTscEopU/O/qJe1M0I1g0czfAyB
	h4BJF5M+3UYFHvIrUxRegJNUPzoAi6bFbMihuDEHUEjCeHY0N5NzxVpxFIkT9wngnkuJYYIcOaV
	HhZKX3vwtw4bKno2zNZDcThoJBrBE0+o6TtG41kNCvrsn3xLxDt+RXx1r32Crkx3Iw6J+YAu8As
	y4KX3DFgkvvUi6v+4uvx6/Zlx0nPXeUJctqQVkJJhH+/egHUygWOUqet/765Gp/8yyOlZVv7Xng
	10fbUxHPauCrPpivq5CMRgRYzBv+62wvI2pFAF1dztQyscAL/zXe+AfrYzPLAY2MxVcbqZmouAx
	y3fhT0BrujAGp/jsju/omA15qcfo1uFLrI/ZPJNLwb5RHXSVTqS6rD4/jB+GtMCYzmbP8EuASY4
	8ybHH1v+E/ghWZhAQX6BI1fdU6isaQp9bJWOT6gyWo93X3XguZFlJqhEySi997FEBLQZ/xmCqpu
	87p4m1h6w60Xibym2BviVq1SU9v0bgEZxfXzKctftOSowK4fnvuEhk4BrkPRHPxaVSnkYbL4Uf8
	9DweZcUfvfMR2hduGf/yO1osFGdJBz+tgJqOFlwBNNp9g5gQfs+WD0eNqbHlLEEt3ZLQUMgnxL3
	yguas9k7Mne98VXYxzO1c5sC8KwKZxvnNvjRvldrU9xOotKPVYC8zfex9u6pACiqV24WcoULYEG
	c5UtP5hq6+ySuf+4qWaz/swsmDtHtn6E3qTj9cr4+0+Aum37N1RYgd+EZBsTdiZki9aQ==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57240015f8f.38.1796114379553;
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm70181883f8f.2.2026.12.01.00.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
Date: Tue, 01 Dec 2026 09:39:05 +0100
Message-ID: <20261201083905.2-reply-ulf@aheymans.xyz>
In-Reply-To: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-10-arthur@aheymans.xyz>
	<CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:50:25PM +0100, Ulf Hansson wrote:
> Please fix the global_plat_data first, in a separate patch preceding
> $subject patch.
> [...]
> > -       sdio_enable_func(func);
> > +       status = sdio_enable_func(func);
>
> This deserves a separate patch preceding $subject patch.
> [...]
> Other than the minor things above this looks good to me!

Hi Ulf,

Thanks for the review! I've split both the per-device platform data copy
and the sdio_enable_func() / IRQ subscription error handling into
separate preceding patches for v2.

Best regards,
Arthur
