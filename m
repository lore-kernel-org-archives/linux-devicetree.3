Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005181;
	b=NU91YjvVFvqAmnXf04a1/RfxJw9zljEqc2Ef9Dqte6xEzyZz6eULe1Mfc0WzAc3wMRSD
	 CurgXnbj3UCIpd7LPXqDMeEQriqo6CHy1h7/5PvwJ1jq6rcBPA88DC0NFfWAjGLdTMP7+
	 VF+Fw5EiKbMGc1+IYVJorztFXq2jSjf942lMnTZ1W6tSzjPduy7LlVics+atIW+BFO/pi
	 9H1W6KyrTcbIoRHHQh53okQbeBNNVuWgZUehzjh5iL+1QnozbiaGJ71h+vV1DyWGbsgkC
	 3kJ1kl/mqgnK8XJvIdw/7v1OVY63tcdbEhy4eb4YdI51OD3A/D5nrDci3bGgwQviJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
	b=wk6Y5vJb7WfWKmN25TuAL6rPFSPh1V5792bQIoiog6RPt8zj6sL0PkfGo1u6Dq0eWpL2
	 qj3asaalC+HtsflgiySW4aU+NNmLklRyjcqWJBZ400Zw/trtIIJCmGrF1VFVjolsdYHvp
	 LOx/LW+q+vNTRoho6tfJSgaAfVVZb+5uAHw5k0xaJtnBb5dWaBGMoLjOocDAaiiJMyo31
	 rA14RN8+7kq3bwrf3cWSiroyyL10LnjUiD9VKU/QiH607tj3lmdj1zYp3CTBblb3q+3X0
	 E2f0yvjTmmAbtNRkDoLAugpXZIhN/NgqJIquf/lakGajuXWWOElcQ6AGnmwgajJjAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4175C606A338
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4175C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10212035e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005180; x=1797609980; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=n8NF0s18zcPSplhtnfAbI58Ehub55bB997m7RBIyYbkqw5Bw9CnSMSmfNW74LK+SD/
         4sGSqELTVxCaB2KDP7GXLFATC+KZIO/2m2bu/8xDGd4iid8oNh3Ec1z/Z8w7qq6LE7K2
         4k3Xi8jRB2YHN8nJ/hLkjK/QY5H8PkghEec2DNOi5AIupx0fPp9fJZ8qlUO+k2P5Z59m
         YTHuH2z1haVl5e3llNiH6A11AOztOmLnn8ODNcQIrIriweyqNWeJDFNtqlqibzaeDlit
         OHWbDpy1HAuLCnk5cp47kdluqYyV/R01fpS74G49xYFfsjVA0DWdtR0PlKkuCurGiwLg
         K1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005180; x=1797609980;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=dRbZPwFNYbHhDq1Ej61Gh708w7skvbttLWYsugbFrMIercZv77d+dutfyzebz05HQT
         nedqa/QmKqSqlFoL0A96d275fdTQKpDf8TYWnuqepRB/OPLN3fL6OfCd7UwZa8g51psi
         3dNch+vN6pOPwIpgCSRM2/YX7LKynobhgtzjErdVYKQvecxZCkQWtlnzs+k+ycMRIpmv
         0DAii2vo/nC3Ih9qnOXz83WjiFlSv/EkiXOzyDrOONDVSwD0Xig4sbN7I4mo+Ad08S5K
         PfIzI3mRzRNbz2NcQf/72DTpLp+1L8CDQnr9yM7OIeEkf4lsjnIFFaLjq/mjQZ79Kqhc
         OKKQ==
X-Forwarded-Encrypted: i=1; AL+hErF07Eo5KI4oyEt4iWxLo7q4d9NuUAr8t2CgRTdHhwU3RG2v9IO34vA/ZGlEvFv9YK9mjafi4O8XNjJK@vger.kernel.org
X-Gm-Message-State: APuU4Z+DoZZb1GQz2B33a5UeLfgVPfkCGW5Mti+T1APvPqUTq3RMKJid
	jExHyGUKy0jNWwMRsn3WGXEDawe8awgJLaTH0594FduECNXJrpTXT/s/wfISZlTTClQ=
X-Gm-Gg: AZFdTZfUTiIGICdH4gTggHbe3dbQ7f1jVnVR9aRsywCGK9BTjpMWvBNW0u3E+lkN4rr
	pvdOFZLpUsWMMtbetOSeuPeCc1TYVghEbHvFA15jrw7XMsPLBmBJc5d7no23oVoJ0F2kX98vDb8
	FY6I+gwvHQYV8Mtt/BK7A49866BqdCLUeHBA5u9eBmF6FJFKXR4Op2KF4UcBIBuCX6XTbTJIbpz
	gZUSBNQes9hQ0291TIs6XAT6Np2brP36iyUZ4TIj7zsi0o4L6PvYj+yo3sybyEzn9izCgWZRPqG
	aQpv85r8xGAUrcLHJse3coqMS9VqM/5Ew5OU7uajv7232BvTO8R+NaQv0jjCINmvfjhd4Xk6VnE
	uWK1hAOEwOG+Ul2TAPlWrv3qG0jPg0s9R1wnqSkc0wQ9Xo9HkM+cXPtnwIIWF8QE4bwcdsjOpHE
	8DMT8qL7ahpNPf5XERwJ5W5OOE/BvxxSj40Xkr2fz4vG9D/jV6YmFSNW/Qih0R5bEZgSYFj93Vi
	X4QTC88DHVC1VK7WtVnZ+DCuaCsCLBSoQSbFKOE/Ad9gO0U3tJyc3TBo0TU7uc0sg/euhsAl/gZ
	oLs1Hxz6+4DxIcMI83sP2Fd7gBMFtobSjLTxj58LZTYIKrmw
X-Received: by 2002:a05:600c:354b:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc27b8eb0dmr61367615e9.27.1797005179746;
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6050075f8f.34.2026.12.11.08.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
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
Subject: Re: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517684.4130260.7472757098928653334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gFywbyQhtvFcKxc3BGQ7HSOAp6kWq8bOUqXJTCN/F4k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lV8XlfeFG3ev9VJ/sVE941/PzRNmtavv7b9yWW+T
 h2ODKPujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAExkLxfDP5vQVatZnO7Oevbh
 e3/kiiy2MPtHr34s4LHIPbS+zNduWiTDf/8khwXNn9a/X8NdfO3B7NcSkxI9etTZxWwk9sV1XZu
 fxAEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> divider_ro_determine_rate() decodes the divisor from the register with
> _get_div() and then uses it as a divisor. Nothing guarantees that the
> decoded value is not zero: a divider table may not describe the value read
> from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
> zero as a divisor of zero.
> 
> With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
> without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
> undefined and divides by zero.
> 
> Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
> fall back to a divisor of one with a warning when the clock does not set it.
> 
> Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
> WARN in divider_recalc_rate() is always true; simplify it while at it.
> 
> Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")

actually it should be

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")

-- 
Jerome

