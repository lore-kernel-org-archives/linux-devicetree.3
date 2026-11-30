Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027853;
	b=ikkdpzGwJXXEMN+TTMN6nxhc3oqBc0qfMtsfFGWUoZJTxSOFfORNaDbkEujCZeuyfu+w
	 WTg4AvvYPzJ9sh2oeJXful9pzaJHbMCWSFBPpJd7FC66kCIUGfQzdUxqw/0lowMCGm61Y
	 R7wb3mQlRPWX5gJyNyg1oy75vCuDU2FCj27uL/flGMlVfZT0JByQmkZDB7iEx+hqjVgKy
	 tujnEEXKjJW3p0j4FvKc+E8PFgFzYIJZajb/82HOoUmLqlM44FmmV/YB5tkw9gsX7sNUq
	 57zWNKpe58qs+d26IOWUqjF4MOiG3sAxSUvlju/sx2XsBlOmDLEEuUeK9IhApiSq+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
	b=WxXzOePBi8jSHQb0nfaNFkRYyK00IfoKGNdyTYs+VEilSJdxDwOzBcLNqsHCw81Kzk4t
	 /0cULBHD9RydSB0cdHQizgcHBMGR7D57rCMomKh5KAW34IVe2BkWBTuhx2DKDEzMKpQny
	 3rRTM0mWrNfBYiqUpP3l8nOs1sS7C6Vy9sA/H4xcrOJ6KJ/AYEyqRiJotcQm3pFBCx7RY
	 txkt9mmrjpr6rFKt1uYea/0/gQbjVfr0hKzNijfQQji+n/t8UTj/hBaFiDPfbAkfcU54s
	 iVmStkzYiEHixm81LhCjp2GwIDju4SK13OcHBkhiUMM6dUOyV5MPJSGfAanxetU726A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zzVXl5tI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69052606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69052606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zzVXl5tI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so98592275e9.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027852; x=1796632652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=zzVXl5tIdLLqdpGw1/984aKb1Qs5ucCckKwDiTZI+pDec6LmhHdhLkiRUm5rZhzrZO
         3bNEqDDYYEtIob+7IKOX3PS5Vyapdvgq5bXblwL3emLozhyIf6/fxAMuBUkcJvezrsFL
         lRaZsZl0YHCOjqmIeLLReH6OK5Tftgu8pxqKkxywsBsyRG/etjUxWn4QNYJGIESojzJd
         oohJURjmkLFSpVUyD0BVbBp1wLxYJfvmMxB8ruRUt8+S3/Hzpmk3M5YmeDOyVNBtwC3F
         c1i8Yfhgxy5/BlS/nrDgA3R31SbilM4AiJp1UsYTK8rjfNg6dfNpJoubntz8HvNH2FO0
         zatQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027852; x=1796632652;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=sPAf2Q/dQYRSeKsdiSbmGhNblAh236L8T/m6+EwjAnpKppt15qNbgTbDD8qNtZ4bpx
         hm4tBX5JR0jPpVGIlDcjgk3ku/CBXfmcoaNYAOCF5eC5ffylt+kw4c3payj7WKlQ/cas
         yDXumfywjKaL+IRpbu/pjHXsbIAITLz2PvCuIJ5ZxgBLAriCngphvR5q7Nif8liCf8f1
         JZnZlVmaW19Gd4ZdtKGp5PnKX7x10N9f8II4VezogNESSlYF3H+T2Xy2PeaIW8OMDReh
         lsL26zTAmgIuJUDt7m2XJQnFudfyxk3VLBTkswJFMDfa+NwefNZdSmiwfg3lCO7xh84P
         NbGA==
X-Forwarded-Encrypted: i=1; AL+hErHsUyLX3nTxbEb7CNCjRnoVmKtmonqhUyqvVUAP7bJF/+50HRy9ZI8KUyLhSap054fg8546WJOlbDIW@vger.kernel.org
X-Gm-Message-State: APuU4Z8ytUFpkJmtpnMnNK51GlH2FC+0X3rB88gbdg2fWic0uZTM/uoZ
	AAWrUPd/EUU3eshj9pV97mp8KG7010vWz3O8zCeg0IvmJ6d5k6EE7Hdn/k7KYRZgksU=
X-Gm-Gg: AZFdTZczP/lS2R7+KsJnjZeKM5fIk0sf70hKMpCydSZK+Bky3OhT9DSSbSpw9wX31vx
	aRngncJmjWAKrz+HIFG24WvXIldgzhLGyc8zK1mhz97zPSUJiCuFvCUtxSdK0EVu0NEY/BRFjcK
	7V05GG7KbX4vHcOOE6L91wuMvTnmzDNdcl0eilhxtS1sKZzV53qCXPH7Rte4PVO2VztpaISXV2S
	F8ov6/h5MzsA41I6g+PX2tv2bzds3nrasAXVk4FLmBkTqf7EnbzYxKptWEhQQahTGljk1aziR/q
	UXV6oSRmgCjd5hjSgwFqiK77pU5OUUGKp41P2hoM4U3PcRgcb3J2QjeMV8odJUu4aHysP/Z5o1x
	YAiUDCEjwMepxq9uTlhvpRyR6IZhilA44jN7O9pBwjZaXVE4HZwsNPJvA1p4l3q4fsaiSsFeGpg
	tz6F4XCcPnTbvzu/hf6j5c/E8qBAdc35kzTMcEAiDfX5hhf1tzkji0jiMJklz7TMlnrFx5oX4VE
	0JjDu165bCoG7oJ32yqrlTs4dhdg5bAY8Dtjm9A+Fc1F620zmswl79e5Fxr9NH+d9FMQ1kGXByu
	/AkMdhP9GCHyhZs67sZkqEOektJkRn57eJLmLJirS2J15UZ2Dw==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bb88938dbemr643353085e9.29.1796027851660;
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
References: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
Subject: Re: [PATCH RESEND] arm64: dts: amlogic: a4: fix pinctrl node
Message-Id: <179602785105.1116420.7950218215010422992.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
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

On Mon, 23 Nov 2026 08:24:53 +0000, Xianwei Zhao wrote:
> Fix incorrect pinctrl device reference when adding GPIO to pinctrl device.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: a4: fix pinctrl node
      https://git.kernel.org/amlogic/c/07b8e17a918f477b7c0bfead5a34ad84352c6608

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

