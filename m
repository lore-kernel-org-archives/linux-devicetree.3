Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311873;
	b=I+OUbkF+zehONPfcSnZWO7hToDlRotY/gBxdlTzhnyTQhxY12NrgbRr3gyG8av3egaz4
	 URSlQa+kta/DzlCCd360XQ+4eb8Z1mznxTrX/iq3cEpIVLC6HWTYk0yaDpVgO/4wId9I1
	 f+lfxRtdprFrVW+d2BLg+eCFDvDRnbQAPhtUQFDxNfBabSvgmBMRtLE7vvfvT3qUhZPBC
	 gyXkEsZk2G4LDYcxEgWmOun58OjkCpvbqrITlkx8r98qhI5q8DCQ/cUZorttCnCL2gOtO
	 tc388Vx/lAHOhc7HmKutXoLm2rXw0ndZNYMEvJucgTfmoTF6HP2H2I2YdIvkx3lO7PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
	b=GHPQUVoxF6Wi/CFpgqEZTpqIcitCHQrvCSJ1vSfSDaHFMZyH3YNPjMXRERzhaGKbSJ36
	 UxtoVhloAHI3DCLxDck1YtcL8k4HP3mQqK222n6UUSFiVIVzLuI0MHpo3xzfpieOCOC+j
	 m7ftLYBm2GkdZWCNKKVIkO1IpdiAMbjxpvXrDVGwETqjcUWNVDCSBRnm+4sAqLReUNCAV
	 jJ4YWV6QMZZ/gF+Nq/F5qQ2LIq0us4B8cUZIzxaGG7GzBmqeCr/VBRqdeosCXq7AlM/6E
	 j3DfgXP7ZcmVgjXw48CQOgw3T48NNTIkIfKqRO5bUToYsK4frzZzTnKJTX9iOFVQwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VutaArRB;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12041606A68B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12041606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VutaArRB
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so113296875e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311871; x=1796916671; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=VutaArRBqv9HPYSvfH5pbLtn7eOkUkdNeGR+UAhjbUxHkaasPzHHxqIw6xAelMmzM7
         dDlDGXT0btDjM7cNmYltYrQvc9dDQGJdDOKE2WsqCaTF+jpi+dho767FPm4E1CdBdniX
         LFo4h5GtQEGJ4oSm6t1SAS9Mv43uJPJ9yfZ1w+Gp9WYx8Q5DqakOZnISlTrsUZMwnIwc
         EeVz9Bqcej0F2zKEYP0X/O2bAdmdC3eBOzZC3PaJN1TL4WiuWTd84yYgzRqJFVKLMPWE
         P4PM9KFgNq758b7zRK9tg+wthnDEjUktDScnQYlr/i4wV/ACBCCK6Dtd2eRlUikvivUu
         kWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311871; x=1796916671;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=1+PvUiPyf+tcql2s1gN/+O+kjruX8KVgfDg1/L3ev6/hInTTHG4qCf64m5by8x8Y1N
         IdTbNsn05OtXtgRAGM+C7/VZCxHt2cWhlJSJIIRV98C6ezkJp64ZeDBDtAVyu4EbtgL3
         6qL0RQ1SadvwHcARkw7hFuwFLi8k61XoeQnuQCeVipu29mqdnAKF2GHXr1+sIGkhSZEq
         6Y+pxzXEoHlF7FdjfRkRa33Rzd3TrhgANBK2B6SVHbiaUE2VlRFzkj/Ba403obrBUmdZ
         /cSLNq5BMPF7kf0bOXfmAjqsJEGua0dcD/s/Y/g5IoEjiPFqI7NLURly2utF2QyN11se
         dGug==
X-Forwarded-Encrypted: i=1; AL+hErHhIPnxJt5wVm9oJ8Gja6PW9CKbIjQnyfG9ATlPaNaif3IbXbsXMKIwr5VPr6asF/vxxTXMvPyqeX8N@vger.kernel.org
X-Gm-Message-State: APuU4Z/6PugkX4WPv/5iROZ4s29uPkl2gAYRY/4d55Nfwc4qLLXwQp4T
	GgVqbSTKDsSOwrkOYWR5ItpKHkn14G8MV/HHEWOEprxjGSDZMVFHOHFt6GLnKnwKAOU=
X-Gm-Gg: AZFdTZeew/27wsUBlW4kKhuTAg3u0TzE2x6ILjOEVNbC/6enD16H6i2w6YXBvqUH+1U
	UjyYdXKMY+qQxBN4Pin3r9NzaFZMLApPbpIHSRiFPPpKLRgOHvh6CH/opayritA6kxUJpcP90Hh
	RjPIGOSrn6KrPdXdVrBfq6qK3P7su4ao5akh60HqlJrNmQhnWk4FCLi/Jn5sngBPbJyMDtKQ2Dc
	vkdy7UtKpI4fsifS8RYDH//4lHgqRYH8FGfiJhb/ofFiNCJvxHii3VKCGWgMwE0qLR78bVnwKRh
	GlsPn/SSknUqS1Q5HcFO7gZMOQM0iSN9bVfb0TjKI5KfixX8Rr2q0xSojQ8wajJrx8Z1bYTqGGn
	5LNzsclOK9TkO8AwBO7Gk6ExHrjGkPxDN8FYTBzb+7kgjgWtUX2U7mpJfVE+9zdIOJ5HD1iP+GJ
	lzXwG13G+Lwv1uoqnX8QU/fIZ+Kv/ZV2WzHkaUfxxNrr+sMmJaewVkgnAuI/K9wh9vw8WBQ/PI7
	Uhxqo7B7oKE6TMENNdTrFIRQW4D3jcZi1ZkiepXqL3+SR2bf0b/ZgELnf4LUb0mBtI7EoYXI3sI
	7NHrsFcOzezqN9ePtxIgZTP1kT0LOB4F9A28Eo0xfJuqkzel
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr868273675e9.34.1796311871517;
        Thu, 03 Dec 2026 07:31:11 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm745762755e9.0.2026.12.03.07.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.11732721321555681254.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3qHT/ipBE3Ok6avOj031aSo5KfzY8JvUgmaRJP8g+k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VayvEF/FI5NiA7ojlsQrmZpEbWnO19g/o3uz9NeF
 E0tvJzQUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImUtDAyrI3V5BGXUZnzw63+
 5KwPzGVp9fbGL1ZuWvzawuhUjqtNA8Mfrkdzrfb8bbt7RuLm1Nc/3aWMrh96UrVuM6939N0ioSe
 CDAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On Tue, 01 Dec 2026 16:56:18 +0800, Jian Hu <jian.hu@amlogic.com> wrote:
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

