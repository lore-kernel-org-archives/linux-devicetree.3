Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551013;
	b=OKhXQwqWmkNNSEI5hL5jys4LsISwd0wao47fBJ/P7GZZlpGZlVrO6hYAo3+bY+bTmhrM
	 xvb6AJCtZDjVOD6p/ltUmJQBhUc7AjWaMGVX6ZNb8nQ1ATCiHMInEgew9uA6DWfeZuCPC
	 KmpPzPTEASt0rIc9Y9ccb1EEze6X1+/+KWWqLojOIuDcF00T3Ju1qwnKLJjllnUQvkh0W
	 CiAcBZ1me3xFmRCaLVvujXxD7Zi26xvWM88jLq4LrH2yFOj/ARV4HsOe6dBcZKuve1UsF
	 pwFYRBRnOKR2mjxJHBIsTaYDVQ2dQ/DKKYlxd9n0ZeMO/I60lW984UcfjH4HGSdnEOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
	b=kN5p65LIaw+XKfOgY5W3PqixJj1TIGfdmY9iZEBpQy6X2uGx6g+KwiOK00u3DZqLFtZI
	 /EdP+/Bmq/P4acgnSeNHacWi5FFH8wqi4V3S7t6ImvV4TLINlYH8YS1CpHuv48jZS2vT9
	 Bo4BIBCJqAkZkqs2PN5ItjGr7vpdoO12pKQpmOK+orYydeIVXGNq0tn3brlGw4jvvAykl
	 9GCjboFBtUc/tj5ySrW9nxQldgks/xxtrwr7+D4VAAG5cNR9IdousRLISmiyxtYMrJvqJ
	 Wd/Ov7xRwi7M5UNWLHxPJ9YXgP6aHhi+36wAagzJaS1jRAv32y2IWBOoDHPVHXcsykQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84D1606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso7558705ad.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551012; cv=none;
        d=google.com; s=arc-20260327;
        b=XlK09UBGh/vr2PhVVppQ5n/s0H/xB0+EfZfviraHXZkF//jqvbwIGLdfv9wpWIyKo6
         0lDInc6HO2228YAbh7P0JZ8G6n9izJ9rxwYEQi2CzMUvQL6rTAhyjiQ7TVgWtXYg6Crh
         OQPVepsbGEpGimfLhYpr8MyrgFy0n8pIsR9Yzf9eBdzeevDY1DHfN9Rs0TtsYBVNz3T7
         mLtWOMUwUMn+/dnovmYC1qEhoJNgQ8UR1qTuCgGIP7mCbdLlt8EBLKJT5/fZFUM+HRD5
         XPOvQtcm+2TGkXCYNFNzq4Kj2hJ6PtdqTrN82eq9jPKIqeltIA6firE9LMvunEa0QwwV
         oVAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        fh=VobqDMXUOwkO6GW2FLgqnTx0sUKkONhYhVfX2E1v88c=;
        b=bujI0drzjqfkg+c9y+lGUq8NWKOFrgBiqfqbE7GbEP4Pi59iBrV605Y3Spf9VTP8d4
         s7S4WiegplLXSsQzbxbeMSNJK9JflDTNHDGNKbVut3YGYc5X0Xfg/yPjkanDwnDNgOd4
         F7wB38Ji4JHX76Xfb3dvDNeQ8v6JC/GZAJloDt0PvB6AWaJ04JPIKZJp9fMMD4KclQ4x
         VTUR4RQvAdjYKRgcjjrC2PwF3rd0URqY6yfH4lUHpZtu2dkG7vtyldJqTt7b54n14Use
         OgI3yumn7bbhSYXPa4s0UpS6PdzSDsyy1fghDamArFBSGFY2KRZbpHLeyv4gE/eDfUYO
         fXkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551012; x=1798155812; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=hh9OWMaCTiQgsOc6r35UWypGM64Tyyo+p5tOi2MStVGCC9bulBebuS6u1vBjQ3rfRx
         R4CQIUU9ZSo0OpUaL3JgwkZEDjhZ0dYThhlQh30uppADObim/6h9cRDqvHZXmFLV45ka
         Lw0UQRMZS+SzKux1Gg7ukAEP6G5c/zlcgEfJPevRH7hLRpeojW5jBmB8shkF3quHwnCR
         +Obdo0ux9NZ2GLQs7X1nfhm4OjATKcv6+pXWjmxju1ac99KcNI3V9gOjtmyWXpwKr41W
         HBGYCuZf2eGR1rtd3OS8bSUbUnM3Pec+Qu2gjG/GnwCBjJnToHqQ0pbRK14EgErMa7Xk
         iJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551012; x=1798155812;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=XCEg4rKUoIQGbhgYk5OgjNNc+xgoLCeu/2xVv/86sikPpZJVw+LFujYTKHig1CiYUw
         ZVxdnxfx0IWPUAMpvVfWvxpR5ZvVqWa7n7Qr65if4SG1FXgoLIoo/fTT3plBfUMQs1NG
         d6Defho4ehHd1ENVfV4FC40sGV/n1JwAHSM2SvbQKPnB4x3Q1X0CYUlNocOu/SdYmlL2
         g813nyanHHJHEkF3fe7YrF/VipqW9FV4rpYJSlQ1UajlmIr7AYcOkLA3UtVYktkpQJeG
         /X+FPO7tsn5L7MeEkjwhA5sPn4ptjlvdWm8xUmagmwolySaapAN47EbwE1obJEVRX5sS
         CJ5g==
X-Forwarded-Encrypted: i=1; AL+hErFDQCXolYqsJPmeQxcHMwJ6Z0e//pq/FWcvbqsEtpy4SD4d6M9OJHlgLzDhC+/aT5YBzt3A18kIMPcw@vger.kernel.org
X-Gm-Message-State: AB4q+uEGuUr50gyaREj2dIkUG+jaqh6wTeYh2PCkvQmYEDxPkkprQndP
	nlyWTvTUKHgXCsVu98X6JAbiV3syOhm/TTJsFKpQRPKpBX/bIoOQkTp9GUBZb5Z7NC9zqHm0xzT
	Tm/gis9nJzNjQfzffNDS4+7lFrkdI7Q==
X-Gm-Gg: AZFdTZcDSh4/5AjHHlDRGMcVGHj25Lzj4XiwWudeeSVQq+vWSXYjCFtCDEsB8x1tvi3
	k018Mwfau3TZLu4zQt8QwInY2SibG+X532wVj7oKAD5CX/Vj4hV6n0/953RIOIbSsfA/rLpxKPl
	sZ+q5KMiGGvg6ZVimTAmdUcASOVZg4CVS+08gKLjK4QcJm1K3u1xKw/wz8aqMg23vAF9Q3ZZD4i
	1oo7e5bRX1widBP+/E9kdXRrLi+71BpAi5TL1X1AfFIP51lAxXgcMz1h+oUtyJlMONiJF/XDW/u
	QUjrV2nminWH81tSaK2h+Qr+SoumuzVt6iTD596JANmWNsRjDMrFV/SCuhlA82Ft/3FxKdkP4ud
	VQGcJZ7RCgzZ2WE9HRTEjDNzjMFwMuYpswZtXGbEQaJc7/3KNCQETEgO+UA==
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f5488823c7mr29679385ad.5.1797551012043; Thu, 17 Dec 2026
 15:43:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com> <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
In-Reply-To: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 18 Dec 2026 01:43:20 +0200
X-Gm-Features: Aa3M54r2aWStGQl4lR3P8pDr07onG-Igy8eNMn3TrKGzNESc8FarOJYHdC6mRBQ
Message-ID: <CAARotkdAyAJVz8MCi7MvGm6Y01Fgew3E8MTqGBHAr3ppVehNRA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
	Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 15/12/2026 10:39, Konrad Dybcio wrote:
> On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
>> From: Asdlerto Korry <korryasdlerto@gmail.com>
>>
>> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
>> smartphone, which is based on the SM7325 SoC.
>
> [...]
>
>> + /* NFC chip power, switched by TLMM 42 */
>
> Some of these comments are too verbose, e.g. this one we can clearly
> deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
> other part of it

Will drop it in v3, together with the other comments that only
restate the properties.

> [...]
>
>> + /*
>> + * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
>> + * have no headroom left and the touchscreen loses touches.
>> + */
>
> I'm not sure I can parse this

Sorry, badly worded. S1b, S7b and S8b supply several LDOs. If these
SMPS run below the stock voltages, the LDOs they supply have no
dropout headroom and the touchscreen stops reporting touches. That
is why the minimum is set to the stock voltage. v3 will say:

/*
* Keep S1b, S7b and S8b at the stock voltages: below them the
* LDOs they supply lose their dropout headroom and the
* touchscreen stops reporting touches.
*/

> [...]
>
>> +&ipa {
>> + /* the IPA firmware goes to the Samsung IPA GSI PIL region */
>> + memory-region = <&ipa_gsi_mem>;
>
> Please rename the label to ipa_fw_mem and drop this override

Will do: /delete-node/ &ipa_fw_mem and define ipa_fw_mem at
0x8b710000 (0xa000) in the board dts. On this phone the stock
firmware loads the IPA image there, not at 0x8b700000.

> [...]
>
>> +&usb_1 {
>> + dr_mode = "peripheral";
>> + maximum-speed = "high-speed";
>
> Is that a hw limitation? (i.e. no ss/dp altmode even in
> flash mode?)

Yes, it is a hardware limitation: the M52 port is USB 2.0 only,
with no SuperSpeed and no DP alt mode. Samsung's stock DT also sets
maximum-speed = "high-speed" on dwc3, and the stock kernel has no
DisplayPort (CONFIG_SEC_DISPLAYPORT is not set, FSA4480 disabled).
I also tested it: with the QMP combo PHY enabled and the controller
at super-speed, a USB 3.0 stick over OTG still enumerated at
480 Mbps.

Thanks for the review!

Korry
