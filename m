Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187674;
	b=UWN1NXaBbhrShQWrSczGDgXGzqvxfkGlHQrYpzs+OC6l/Ff4JeJ3cNMBkErAeThHTluJ
	 81VJL7MHbFI+k+vEuL+OhEvHSQOIjlPXJXxLtOz7LNrW3D+m0wGlCNr0hHCVbzjD1NZC0
	 9F3Bv798P2tGal9IrE/KQwOrwbwTn8XGK5X+b1sRjdWvQxiTV+gLrxYi8zCv2fxoU2Xmv
	 ZdQqQb9+7r9d9q/+jgRA44MgmNZiLyYQuRIqWHrTXhKEtqy1L3jUGYGiQsSmwVOsoZ1Ai
	 wSga8NSJsw+7qJxcEh6qvTFJgzxFLaXqZE4HjspL1ggmgJ4SfjLIRUFo2GLUbSFcvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187674;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=;
	b=jXqyv+Rc5erC4YS52EuRheiTB1uiY/AGr2UJLujygmNKaiO7QjswfKNJChyTuR1+vnzj
	 JWshYCwkyb+Fql5701AC36EUlUVfM6ftkipYs3sLBgBtxArB9qUV3J1N1rbVGW5PzVGzA
	 7uadTePjn+eXIzfoVdFDERPUThjWa1docghL+5pt16AhDXpICv0tqa1LcPEM0Hb6n+DyG
	 JZbmPeQu9BgHUbsjVMZXZn/pP9k1khhzJ8I5/qGEfeoI8L5sa9yH9tSQBBd32C33LKnl8
	 Vz235OT1io5XsOj0PNa6yStMyiNQNQDFahlI+cwXZ58mAb9G0OEbciqJlfBKAlWpP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NTa1ROIs;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D31606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NTa1ROIs
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso4207619137.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187673; x=1796792473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=;
        b=O0HzKE9SEAxZH7qsnmO3h8c+QT/a/s+p3AKOpfG+XKB490HbillMvRXjYllZSB9B1K
         wRpogUyt2ZW92lslXhzEzWFd/pyVk1lyTvsXQuoJzoaxe7QXC8UHQUNs21VieXc+j7C0
         TWNgRszeGrnlHREivBwOQ2pLn6U6UIVgvtjkYmXbuZB3DOqgXD94WKZ+4kP4SKlXCr5O
         ZsOFfEvcFmoXWHLOFRWCg7MK2q42Sgq52TQfyK+DmLn1ocz4OOHHPv+yumirpALne8Dx
         LHoyyHu+XxJfrXE8OvYOam8kOM7mATLtqe3cGVBmd1mDhPLjfN+70g363NW8iCVwfT/j
         Mx4g==
X-Forwarded-Encrypted: i=1; AL+hErHbp8XuJ3ozsK+in2hPBwnOJFHf9HeAgUGIlH1JLM4IpjJUhH4myxLUCX95c3ZKWK2p3nhLovPofa4t@vger.kernel.org
X-Gm-Message-State: APuU4Z89J605MS49El8noazjNSgHpyv78b0bwIqgmGlw7WlaFrJUPTc7
	OwDc1cZ8GyJhzYqgBQ4HZodNiuovqdgS7N+WlETPv091bBI3wKKfoP1UgNVmVxu19A+bw3+7eVx
	beHH+yk/7xYAJCuigY0Tb+HNByoOhmAdbd6kJiYnI4FCEBEs/TP9VG3zS5zpmGSvXyKfXeZo81V
	RnO4L9oodi7q5hNJMayAvSyi//LiClResOXVpku3tf5iJmg7W/R6laweCVu+ErqLWW70EGj++Pw
	CPVkGeYPE8T2XkFwi7qJg==
X-Gm-Gg: AZFdTZdhl1L0CALfTtpmFWXBeHM4/SS4zJr4DkzjSgIcAAjJEWomqtu07vWjq2U/m7t
	Ey7FCvM9fp/0l0WHIj1F/V7Y/3XYOu/or8BSxh9YFL+5mu4SVnsDZcLyKgS44JqzL+GlQIFyr7g
	mM7FhtrqzFs1G87OTIe975IGpDlTKHMV9W3GAbP9GmiUKwuZ1+FkqGa5YZ/eL1WTEG/I8xC/Krd
	bRzVzLLC5nusLruzffBhhE5AyWBeUZMwq0E7FZIsE8eialSfxR2+1pjMsvo4aAq91KUuZWLWDgr
	gukfnhUDA9lBqJJMUppRK1vYwVGAkQPh222ab1QKOtWaSaMSGt11ZweEujawWrcRo8qEJYcPczy
	SYtzLXhKkgWEUCbEmjgqDgSflXZns6PTKlnf3xjdsA/Ptzr3wXObFmmPPRmgssmrEIrJR+kgrZB
	TTJftxUi4ZVh2bKV9s2XusszcTrNlgVp94pvmAHiwdpag=
X-Received: by 2002:a05:6102:448b:b0:7a7:5355:7fb6 with SMTP id ada2fe7eead31-7d739780b2fmr25994520137.24.1796187672802;
        Tue, 01 Dec 2026 21:01:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e180feesm3005395241.15.2026.12.01.21.01.12
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ad74fdeso203132456d6.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187672; x=1796792472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=;
        b=NTa1ROIsFHMZSYPnGR2dJ75HTLHPxlxIsmBumxd/wHnIQDNL23DbHc2QrEZ/Zd7sid
         FaPytS+/WR+2StmLJDl2/IKLj65iT2sj+wIWvNyifbwNnDRaMWQZiFx4Ab7Qffo3uVtD
         yQJSmYMNuJ1N1j81yCtTeSgu0OTpCwao6lpu0=
X-Forwarded-Encrypted: i=1; AL+hErGjAVTukGGUu8wyomfuuJMzIf/QeqVeD0RxzLLW7WDiGgKHSKLzcYF3MAvh5lbmuh40WYMrWdX9mwuz@vger.kernel.org
X-Received: by 2002:a05:6214:1311:b0:921:1d6d:6674 with SMTP id 6a1803df08f44-9213497c169mr780802606d6.2.1796187672066;
        Tue, 01 Dec 2026 21:01:12 -0800 (PST)
X-Received: by 2002:a05:6214:1311:b0:921:1d6d:6674 with SMTP id 6a1803df08f44-9213497c169mr780802446d6.2.1796187671674;
        Tue, 01 Dec 2026 21:01:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213515f467sm339788026d6.41.2026.12.01.21.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:11 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 14/22] ARM: dts: BCM5301X: R8500: specify switch
Date: Tue,  1 Dec 2026 21:01:09 -0800
Message-ID: <20261202050109.4063491-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-15-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-15-rosenp@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:54 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
