Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231685;
	b=nrr+c2ZzqjfYG2/z9SnQYJeZR9N9JVLbY47BNv4DiEeGZVTfvF1Y2Yugyzhottn1tCFy
	 0mJnVl8J4Vf1xA1B7o73QL/PmRRZYeHIYJfOhJkXAtD6phTyDNIXKPbkFu77GSzlyo1BP
	 5Ip2BdcX442nef8gtBTGyv+gSr5PtO9uNUIIs+0PDCvGy03oApYHhA58Xzmca1DmW9KRC
	 ID3rH/8yXQasq8yJlakPCAPfO7qKSXIVy8Ewm6B2rO6AdsZlLFwOEDu99BMZDEdmtMz4R
	 0okZoV/tlyLQ173BeTXiOQldNPMjKQRrmroVt6aJk/cXU9oQ/f15LXiUwqdJ+kwfxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
	b=D8j0u8Jgrm6S5Qli/WtHBZr0/eMpBaKJS8F7LjLi+fdN4OlWg8P39FLQvG+OnFzTC+xU
	 O7uY0zfDV3T4S943NW0I8LmiCB9ZiL+bUSU98Ms51enT0GeWv9j14bLSJOSYrMgqtqaPu
	 4eZeyYUOmzljAa+9LlrLk1R7qc5fulW2G9Zv69bAVr6/nzl9969zOELumFyE2Pn5BbQ1r
	 N7wCClIQ4Z5l+H72yNqnZm8MP964xjiyfk/JizIu2Uclvrr11vxAsQZ7NbqU4VTjEPdbS
	 r7omoJRhxEqsCm078SZkCxCD1rto9Fwm2CpZNJhAe2jJKpIc1IflHgwJU2keoqHai5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0893606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0893606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1922933e87.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231683; x=1797836483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=yRbS26avSM3da2U7GM7seZACs9KKROvYagNp7tW5vgtDSN9JhoifzEtUG8RgXO9XdX
         YBUYqPzNe0NJvjsWi7xUAuYlxr9QGFIETB+TpAjFS5qLF6QJ8BUZJssyZAtVphhFPvhB
         pgHLGmG77lUJvMmh3i5VnRq7Wc2XkK8Zr7wPnZjzG20UKpXPedOSjSPQ1nm7KjV3w4jh
         XC19+MsqqE8MBgLTXMMVwLjFkdTYLB7AGNi2gmRnHYokqKEc6H4FaakEczY2AcikY1Wp
         6bIEitvqZXpU7OWD3z+81Xb1oXSQlL6xl4I2EwcsqUh9xx1YdkFaIITFMkwOmX2zPdtq
         CZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231683; x=1797836483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=CCNGK1N9MRYUKRlVjl/+x/w8A8N8cPuQYV5Eshggan4whIPNiCxgLO5/d8irK91eMN
         GR5mreet7AkQLq5Lj+vtq6stkxAp8uJMCbYXlpuJj/pkGYclK4J/1vmdkgJ/IkDpUj+j
         mx+AmXXViwTKxijq/8ZAz2x/Nws90olUr6BJGBPrsnHUkrxJA4XbcU+9+A/iaFhOggX7
         k001royap1WWFSdTlStwZrBihjUp5ai6plozDqcJmKjsguccFiAvN4boIhYxUB1DDuVF
         VJcE5cHy+GeJJg6ZBTeE4hN/QzGMraltF8eF/D/boa+ZalHSd45VQHa7qKxZ/x417z1a
         Axrw==
X-Forwarded-Encrypted: i=1; AL+hErEm4kUgdcn9AdqPSmUSl6cilFvhw4BpKMrcsW3qWiFN/iOjwtkK2HmJdYsR8ov1PccYcHZI/bD7mg6t@vger.kernel.org
X-Gm-Message-State: AB4q+uHPmykr+/MCHVvJ8uwMMCAlZ76firu/QvSDJVQBLYbd+mhxWnQe
	h/zD0Q3jNVpzI9uOPzgEWsYolzshtWZBC2fyfgq1tXkcridwV8Yf0tUb
X-Gm-Gg: AZFdTZfwaNtTH9vmiK709cHuAjn9aeqBi/WEhz/5ITKEctlCEuZVw0ZoKdfB+vhhZFX
	2eaWLNtt+P/6Q3K5oG1ouLmIWTyIBO2bI7+zsmBGe0gXuuZ3dPrwPr4ifL8F2R2y1mEpjonV0v/
	CigIu4LJ3D9AX4Pq+S1GBTq41S9TkNEXsl921ZqoCIvwcEaClt9QsNKhkPUafzDNKPwmgKm75XM
	RKDUyROnbyv9Aif1ghc41uH46hC4QM2Ueh0qn4qykLwf/ByoNnbwhqefWMzYyXRX5xiO1xKHIOL
	jJd4lI7Y1GoHh6o4RDHlluL0bQgrYIMkGxKmtD7A8g8I1VcX/wLmw+aeg48jsdLx0Msb9sKm5cJ
	TZPdF8ttpAidqOxzp/p3Exnmf7nDIgsF5qmPbX5Vb+tZ6gu0b/KFSyfYBSlbxOVwo8su70kXuPw
	dHY7nverW0WxW2XCkG6uptvu5UmnajPPLcXG/m9ABCTNPQszLaSaMPXECjSr376kwbplJ3d4kUS
	ArBohfdUs5UjzglOvzn1iSI59XoIAm26NRsJrnHapRWiypEInbfvaayF3a9/3WMygXcJ9/o+B2Z
	TXATVop9OvTCMms6iLBKddo6Gr6HMJiaXggWMgVxKYaHeeIt9egs2kYACRaE+puX1Q==
X-Received: by 2002:ac2:568c:0:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c516081528mr1346951e87.14.1797231682639;
        Sun, 13 Dec 2026 23:01:22 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm8309179f8f.51.2026.12.13.23.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:19 +0300
Message-ID: <20261214070119.1263046-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213234732.41342c2a@jic23-hlaptop>
References: <20261213234732.41342c2a@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:47:32 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> I'm curious, why no support for control of the thresholds?

No strong reason beyond keeping the first version minimal. The threshold
and the two hysteresis values are read once at probe from the vendor
setup table (B_PROXCTL3..8) and exposed read-only through
read_event_value(), so userspace can at least see the trip points.

They are writable registers and in the same scale as in_proximity0_raw
(both are the 16-bit CDC value), so adding write_event_value() to set
the rising threshold and the hysteresis is straightforward. I held off
only because there's no datasheet, so I can't state a validated range to
clamp to. If unclamped is acceptable (userspace can already write
nonsense to plenty of event-value knobs), I'll add write support in v6.

Thanks,
Adil
