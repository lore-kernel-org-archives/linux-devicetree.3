Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=JMZNEylbxm7Q5m/nag9D1yQ9qeJbPqvb9YNNlsL3iCzyjZR0tbd1LZn8nj/2LbKW4kCK
	 oTtLF4yv/OQKWISQYSPKfK2uC8ZU+yKu6SUX/riQjSVlJwc9BI6urSygpQ00h4dnAcJWe
	 /jrrGseKzx5Imip8kI7pEJ0HEJLdRAE+JPBh+hRYpmMK++7U0iSMtEZ2Op6gdYGlAAzVW
	 oBVgwMobazEVhNPIKpg7zOKoRrv53VD3zBIK2LDUnhZQDOLDHGqFnh0+JIj/fQYuPyh/O
	 HiMC67TBtrcKL6D2l7ul8haqpjA+Ld4RP9fYPkRgG76M49IN+eSmiTu8QoaziRU0W7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
	b=RN4DyR0n9X+fNN/4z/dpU8eRP1symOqhYcUpYR9NLYCPAxmBFJpcvWwtGvtU1S+wdAfz
	 shq1ArmLdWImfXJ1qgqbZHS3qF4KiUlWexighZ+mVh45vJAitmSR2LipbdfvsV8JKXyZ7
	 kGDMQXO3w6rNHB65QBVwvHYhLuXkvvtMg4YgmG8URJ9hC15bz/s1PYUwTF3scy8ipf0cL
	 l7OmkeRd6WcptK3WtFTlJOBE61fCbMmPxOz9q9bo8wgISdFZKH2Br/n8CAch2a0NFptJn
	 2lsNp2oRZEvoTCrueQC2bQCAyiWJMPRRQW6+3NanvVmNqX/lRTInQR8hlKAdKWCdPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rGp/WcaD";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA8606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGp/WcaD
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c530a7692bcso16024366b.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455806; x=1798060606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=rGp/WcaDsAnjc41Xk1YNYul06E1ywq5coIIHyRpkxfwSkp5lFZeCiysEQavwuYfO0r
         HkcJmm7FNSZEwFpgxOnxsfVo25BqdZtSBp4vFRnnnKLanERwRyZojORY0CXhDZ6/GFDL
         Lwe94h6yHL08l1vUZdNG9W3lI4asTKEBVA++TpVVeUkJSWfwNTyOQFyPDbzfm3IZ7GYZ
         qqCPp2UERtwq+JqfkDsZM9Awd59iPQvhjpEp9L01Bbts5pmkhcIavVyF2rz1aaLngdh9
         Ih/ZqeKp0oUJw7XGkNavblEii81oQ6r1VK01pgMpE+Hr/kD9z9zSGD9eO4fp13TBgG/s
         lLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455806; x=1798060606;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=o63WpIbRlDJnENs2jZwIUpImon66uqW8HrNIbLjhpknBNQnxOiQtAd6Ci+xZTClr48
         lgxMGCYOl0otImNJfTzQty8pvEBFk24Ix2xSIsKYiC2NqNijTOtSYIlZCYQ+o4zjvVk4
         uTYd13g+mRzoDONDesPS+ihh9+WAvvzP610srB7XvlSAcDxbRjbV++WTltV1GOs2Ah0c
         ldozv6uvjZ3PHMqztFAMk8JdU2sS+QNk5Ipmn8u5y1BOvSpcCWuRlqVlkbTScXaD5NI4
         VcexDgDyy721pKZTZz7EDq51yLeO44htdiHFJlf7Ckx0ASnTkzwS5+PYTH1sv2SSjZIQ
         YYsw==
X-Forwarded-Encrypted: i=1; AL+hErEDUy+JAJ1ORBbxRZcoyL7E8iNpNXz1XblZWAXeUvGArZIxIDppYGWyYIDCkaWKtjj2GDgmoci7HmcT@vger.kernel.org
X-Gm-Message-State: AB4q+uHfvxvP8EWw1ZB28YozAX144ClaqKBvpzLka9cgnuRBXZWMmR1b
	PBZ2M7PXE2i6zEMWbGliYmYD2ijsMUr9xFpKLx9pk3xChJ5WXiBqekvN
X-Gm-Gg: AZFdTZf++grJ+YCnS4DjzYoVuntX4pF9c64rUPUDeVE8JMwdZpH2yfqJg6weUYcAxfl
	Lewu5TJmJRxNchAfTUXCMjmMtcpYN10VTGjTns5cx1zpJXni+bibhOOZ8oLPy6Sidbt80czzcuX
	l31kaJfTfzyN8GvJ59Q/Vtsu9LwXhrbE9yfQyQEZIcwgGLCg27kolITYrcJzW9G2OeNh/153tpC
	8yfwb6VKx5q59NMjvjk82Q54WGmCAO5HwxAPnGz/nJILhxJudMijmxkeviuq4JFasoTslJ408w+
	T85AGYZsJswgHI89l8v2kWQaFOhmF46bbydn4IeZgrbGevLoC5Am9sl1TkrPpSf1swIdaD4QmkG
	yv5BWd2JB3YaPJY0F7on6MMDpCmkrQPbKigtsyg+t+dxomNKXh/DnOxQXzBajygZmva0fClohpD
	18S1mawycKauIdY0oAv2fId+qN7aKSXpMAowkhhLYgRD6OYQlLFszCA1a5c7FYX6sYmVSkTzeUC
	9/I7ddxwuILhTh07Q5COwcCnS/Ex2PB3DGOSEwKmvHmdP/F3uIMCuij6MD3XY/IMLptZQmNMF/4
	DWLOWWVdeZHC3b68Svq1uERMKE/qpKq1exvESOQbjLvGDtHo
X-Received: by 2002:a17:907:7284:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c5675154ac3mr285570666b.31.1797455805670;
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670efeab4sm109509466b.81.2026.12.16.13.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	arend.vanspriel@broadcom.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an embedded WLAN bus
Date: Wed, 16 Dec 2026 22:16:44 +0100
Message-ID: <20261216211644.225038-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-4-wafgo01@gmail.com> <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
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

Hi Jie,

On Tue, 15 Dec 2026 23:34:06 -0800, Jie Feng wrote:
> > -         the memory. This only works with the Broadcom SoCs from the
> > -         BCM47XX line.
> > +         the memory. This works with the Broadcom BCM47XX and BCM5301X
> > +         SoCs and with the WLAN subsystem of the BCM47622.
> This should probably be more generic, since the AX core exists in more
> than just bcm47622. Try to figure out what would be the best way to
> name it. Maybe BCMBCA or BCM67XX?

Ok, BCMBCA is the better name, it is the family name used in the
kernel. For v3:

	  Host interface for a Broadcom AXI bus directly mapped into
	  the memory, like on BCM47XX/BCM5301X SoCs and the WLAN
	  subsystem of BCMBCA SoCs.

> > +       /* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
> > +        * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
> > +        */
> > +       bool embedded_wlan;
> Can you explain the comment? Other SoCs bcma could support might also
> have embedded wlan.

It is not meant to be BCM47622 only. The flag says: this bcma bus
is not the main bus of the SoC, only the WLAN part of it. Its ChipCommon
is local to the WLAN block. Flash, GPIO and watchdog of the SoC have
their own drivers, and there is no SPROM, so bcma must not set them up.
Any other SoC with such a WLAN block sets the flag through the match
data of its compatible.

I reword the comment in v3:

	/* BCMA_HOSTTYPE_SOC only: the bus is only the WLAN subsystem of
	 * a bigger SoC (e.g. BCMBCA). Flash, GPIO and watchdog belong to
	 * the SoC and there is no SPROM, so bcma leaves them alone.
	 */

Thanks,
Wadim
