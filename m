Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436051;
	b=g12tU7I12JOx4np1ke0cEcraa7skapveSpfPjNPv9K+joLcli4JaxMebBorsbktpse4q
	 TnF7IC7A/e/auDwHxugGWySBmjH+IcEhbDXnVkRJgDt+miqVyU7tGW/W6DXggB5EdquiF
	 eWRKy4hDXJ/WDT0uwtgW21umETJqS9OmN3tHfH2y200sk/OTYs62Nj86f9qQypjtq3f2B
	 dkVSVSuzs21Bc21BTW3AeiWOTRFR2lxujAvHhOIEUBnFSGmIDyjnIpuMhl1cmzirXEzJi
	 Z/Q3RNI/IoWxfnWna/Kp8xGs5mnLcxH3xlaFXUFnZpYHUhSNUBqbd8AQE+Tw/JhpzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
	b=usZJoND7n8hx3/1u8AdMILmpPa4HZlGlJ3tlIBOppLHbD8hs6UZ7Lvbc2q+pSqd80li7
	 67QIuCJ7FoB/n0ZbCiW02mOKWxdBM5b7K3aFxww6rS9xFrjnSH5G6h2zjiQfc8rPsxna5
	 O8jMO+v1sBa5idjvsdvNfoDU544VsiN/hkCzeWkqa4N+10EyKMqgntigtqlfVX0LeW/8D
	 ZYKpAg4TlZztLfHuktklktoXmJwd4uuG1tajPMIYQRJAV2xqQ6ygAIg7W0SMTdmuZQWy7
	 AFBJjHv3B/9T/R/dnybTUQoh5o6NOruVky7WF63m8P736PRs16nuPbQQbURy69cA4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ACF606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ACF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1819686f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436049; x=1798040849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
        b=bydJhCmSBAmJCsMxl7GBNo9ccUg9V+vGuVu1yUoFQs9r2vYDzufXC2i7H7YhZyd45o
         SYdLNg0NUkEKHBSicUDCyvuiMYyIcbb4IAkrPgvxwfDTtfBF56PUlFroS1MsPrxJoIGg
         Jz82ZcEHOwIyc+aOukb/S/xsxn1JCYAUR3YBVcSikNCvDiaheLHIilAlFU6MPmfIC6ua
         gtID5qwanRmGjYeO4+dqKFnz1fi20JEAIbxwZW00D6w9ETYd+ZZZBR4LFWovUs0cTKr7
         1CX5+hFcfFwI+nfm5+E5uky8+mbQXAhHBs+4C5d3WnAZPPdNr5f9FvaLriFSnlK6Vwm5
         XheA==
X-Forwarded-Encrypted: i=1; AL+hErFKpE+5wnzVY1PPJ8UEcUJbb3slM/EIvQMkRzoWygHKBvWmyqSuvwYcIat98bsojZ1crHNJYfiYp1nm@vger.kernel.org
X-Gm-Message-State: AB4q+uEWvKeyJk54fQVLXsaP7DwwhIUYsvxrKYhYeni3mPh0vZIXDYXW
	NUh2qmDHYXyHPcVRB9bblV/AaMP3cTVHGQRzNoASZkXeJZoZCTACKqm6
X-Gm-Gg: AZFdTZck+Xcgx4PQa7IfKSMj8QaLs33ZP8A85W2AMUoPv+2G7R+4TkCUmHgyZP6YZQQ
	/7+wC1R2Z2CO8MaCauEcXRLGZxBtlXO+Uzb9K2P9Btr0965nQrPB5iOzekuKgcRbmOmrk1ukcYw
	6L3QEbBUf8V1qNROM1Owfdxjkh2iuj3FhsGNr07aYscpG9zDZi6P0F+izNn7kp0dx4e2hYZeDTm
	7feki3XyIUq38+HsIkbDliSvh5PkLyMTPNADsjZQDqHTWbVlMkqS5gGjyPvR4VUN5MqR33d/XFt
	R1eoc6X0NVrYLhaCYKQmzkL4XobX6slUUSN8kBwniT9G/ydTC9cy4Z/J/NaEeme5yM8Xr6TT/b1
	VPa+Neun4d1/hvXI67cglk39wTPxo+ejYV3nKFEr0dN920zlZYeQQiBhxaj5jk5nIk1RZeIxskK
	u3oGPN1xxsADaGKhoPE1qZfPrnD42Dc3bXuRrVoEy4K6dV/Wwo4MRCd2rqxjY4uHNqK6Visdq1c
	TEcdx/eEMYECPcizWEQnEtTkR4ZuJa3BFea4TdcvLdWuqPw4LEjx6DyHap8lirVjmbnlvV+nl2l
	QVGGKJIZREyTn1J6of3AZB4xfwxebjF9Xjb4NpjXJFQJX2F39zz/11BOLbXKnMqDozwJPOeq+Ye
	h4UHZzOTU9ckrtRHgO5WsfDhEMtuiyC6s7runOKKipliaZszNy8rY2YDoBn8IOmB29/4=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390;
        Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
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

Hi Ronald,

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas
