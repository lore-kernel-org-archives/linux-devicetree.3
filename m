Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027853;
	b=5gLZKHYC3V3kgdp2geUVkVfQTGbb4mFyfIkf7HByB4u9HL4C7r4Ed0r/VHMUBFXwLRuU
	 l1E08MvjPVo8PqdvhmZtoQnLwqE81bS/eEIlMjr4tyNKqwWKIJ3N61vCjBLfGybzFx+Fu
	 4BXLu852FqLC34S7WHiDeOWWfXPLmJRIzf831OdtsJPMMYU85+ONG8/tmVGsjJ/Ph1nsD
	 b5aYruR2MpzUKwiSUo4czkMv6ucVI0K0ffi5fpwjpr5EPcMaCzVVsShV2rAiLt8iiUC0D
	 QNPNCraguJsR/dx4owbNP6QaTdlHfLorfqlzpqH2+h3GSm9D0sZ20dYt4ITTf0gooYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
	b=b9QqLMfa7fAHlCnnFkVaqIzUq5V6fm03Ju2vr+IQtaI+Iqewp0p2azeVr1pJmrLwneX6
	 jf1do3B5JYCcTOmPcpJiTnkZRpanWlkkWJyFIU0yw+VkTV/oaF1DjQPcF+SYAWtYrRlnJ
	 YR0K3U80OklvmaI4e/waFmVx6ukolymOaiQHRx1tGm+aOCW9Jfr0duegX9O/kRZhn556y
	 mUErNKyHtBhWcCMfVLSH7LvkHhqNxe+/F5Lx4caoP9vyhXoTdOqKaMRZomXM2Hrddu8aN
	 uHCgg22toKel1UM2p97lq8pNNMjm4BuI+MOZUhkgjLrXfM1/kT36kPhjl+U2qgrlqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF338606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF338606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9856116f8f.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027851; x=1796632651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=XJZARPNGW6PHHU7JWTjL2/ikK0xo+pe8MrLRG2yTt7WZkMGM+A7IaFT0LjZbq88B1h
         W7KOSKiXsEUA2N0xoCSEu6aE2bVAStK69LwQz1HDWGG1MneBUVsTy4fQ4iS/ZF3AfhE1
         AvNgebw7zC0kNj34iAopISo0leo79baEqbu69EL6kAJUCZR5sOK/qrvaf2Ei1qvA1kl5
         YArM9NCfbgohoWV8p5S3wp8/FheYX6iq9jTgZrhj/5l0kNBzvXa8+4ll3I3SriB1xaPC
         R/oWU0dld8EuaQKPJ2n+T2ZRxdZjotG2pkYqtlTPNJgQR17wEhwJojRtDe5MwtNUHmZz
         ifIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027851; x=1796632651;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=maVXx4wIHuajllBWYVaMf959e09McdwV9gpclWwl8eUnJ3dECZvdqNg5Lw6C48YcqN
         nsWKMoU3D6Ve63CauSZ270Fhwm16ouLHMq0tDDufiyMuLqqsX8L4zu88qXbxAW+1ubPc
         BGq70yHZ+rSQ7buN+DydnZx8o3PGtzZ4vN6d3mh6ugggFGjylRozpaddevg/LqWqWBSz
         QXtCFiYsuU9h6DhmJS5ePB8pEv7ZS8abUtjGrmQTJiS2lByUEn1WrwX7TLayIVFIyd9N
         at1L//uAy3/CR4AJ5j2hd+qYSWxbcncNt9gg9vIrwlzBqsjG6sV+S7f6bL0x6XtgYvO5
         g06Q==
X-Gm-Message-State: APuU4Z+Bbf6yp9csyUMVtOCVbKK3Na++7Wzl37AvE7xoXC2Wkn7IPrvf
	E1QwEZzM/7ckc8bV3QmpLa+gof/EbG3gmFE0unnfKaINISFTcdmqbItf11ACOn/eq5c=
X-Gm-Gg: AZFdTZfN3yLsUEHKi0FCSNEVhdNI08dHFdyUyn6BG+eM8g5RPaVUH3rIf4nTx5xI4u8
	gbx3QeIe2QualK/y55RxkwlZ8Dk8AiR6aK36lNC9pwB52got/lcN6sZoFBARSugo0OcK8nydLoS
	2I9mE0g3RpCosZktxBu9wJrKs9GHAyoHXLxvcmc5VAEdIgXmhD724GnTiNQ34bN3k5GoO11Pwwk
	pXRyMT4pXvnmmmBN4Y6Om8aoKUMC383hXT4JluGppCoZoETFCfDu9PP3ECAaarqzdoz3tG+7xQO
	QvGh75eega+9T2VkstwDiqTv50Z99rrBfUUhXTalKZkM+CZ8AAv4fyvrlBJ2GDNud9sYA+47f5I
	cUGcb3hxrlr6qOdCoPSpNs3mHCrH+q9o9HFtEiL8hiwr7/XevGYfVQlwc2olvHVA/P5Dx8zJ8Bi
	+mVf77qbLfwz1dgzoqp+pxyl443PzkwmCPsGDOlTlLuqpq/cBgTRvF81GMn2CKrRrRdbjMkGgbI
	ccVxgZ4o2yRZkg2LKJlaCA0W8TPX4BGRIjw/cyia1bjZukEfjhDasB/TxXzvsnlRz2XIUWhjwws
	eDuzDFeeh+TppGdFCQ2/i1inFMCTRBESTDkdChKF4RGfjX/N0SQ=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr749435125e9.9.1796027850962;
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, Ulf Hansson <ulfh@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
References: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
Subject: Re: (subset) [PATCH 0/3] Power: Add power domain for A9
Message-Id: <179602785027.1116420.12436969011085611399.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:30 +0100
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
X-Mailer: b4 0.15.2

Hi,

On Wed, 22 Jul 2026 08:39:30 +0000, Xianwei Zhao wrote:
> Add power controller driver support for Amlogic A9 SoC.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[3/3] arm64: dts: amlogic: a9: Add power domain controller node
      https://git.kernel.org/amlogic/c/c12d57bbfb3b1e15bdf31f1f7eb931251eec1e1e

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

