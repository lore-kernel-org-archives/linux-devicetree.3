Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040173;
	b=xVUnav4MNfaRFYyYCF1qvQYpUffaRy1A+SfLxDZQoH13bI5fZUpw+npqJXVJM9Ql9Eiy
	 kiU4Q5rUwkijz9J/kkXS0XDEDDFFkhFsg7s/Gv/uqsZ+TCQOP9WJUrS4Y42L2f1MyIxv9
	 go2HIpcXA9OOl0VBz0olFjt/ucuHEuHjM3UIX5gHyyHvhUiwmWfbSvMhmttBPf9RHwUtg
	 PQpNBW0tu5SOJZVRgX+Zpi1lcUkEU756x3lR/S+MTS1WK9YPlDnEcadLjJsKyIkMLQ3dt
	 3MAWZ5/HIoxpZhjHtV5A6GDN19jxE0sNtYUHzQxjrA+n2OMm5gv+1HLeSXtuCoRUcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
	b=Ij8L0/q0ZU7a/U/HnECWxAWpTXaA/X/9TaRiDtg/bhHptlkjsdGitvHkcKpKUNd3rym7
	 yHL+IoK7mYOiGMJpDS8BzdjmIOZ/jUNEE/l+W4zrwtqjkGvPUMMIGOMxZEQ5UPpY5YXq+
	 YHc21U+v2hUO7GY7Avs2BPwLKJ1yLDBO8KTQYdXhDcGQGy2MNLw/sXXlhk1eJnjW3dEYz
	 EIQXtppLz0i7WXhOfJxbU+92gQLmajnOuw38FITfUoAHyswFr3HesrNdSBUHuKixNHKnO
	 RrlWhhdYsh357Nf/UXpdFOcbduG5l29F57IsGOK9spzYPQqKM+/YjzYFU9jdsJV8pEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="moJ8f/gu";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C03606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C03606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moJ8f/gu
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so1150261a91.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040172; x=1798644972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=moJ8f/guMO2N3dPisEd2lIbI/5NMlieI3qHaByzDofRIeiKi4Zf4S8K4nWRMvJMbVA
         yhNwVK3t1dzM/uJEDfXBclEB4CvhWobrFvMPU1ZKbq9z7z6cq5PAdMhHBWTf2DQExx+b
         NVV7Tbu6RwPSjo9UG5dbVMecM22dYzWmgB0GVN+8R3dMd0DlsMl1JY3Y4/FGNOEvl+4f
         bcaUj1NTvIem0aTBpPSYNp3Fy3iHnjMHz5qZsQ6ycGM5tJE/Iao9rEsi3CrxBTly4JRK
         a1+SGtPvmwBs8HB7bttHf8IhRL8Qv7Fn4z217Og4uuPzAmimnokIIBIl9jCBoAZTb96w
         VzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040172; x=1798644972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=tPpRcqVvzIWaCx+A9YpTCpSXPLS5CakPQ3K8qDwn69KMc8UuVkRhg4BQzmkF4B8dWV
         hNhRGqkcuDFSml00PBPTzpj6N/xVx+s7RjcoHXAlQpunvqyk7WQCytKMhUtl6imKwFYA
         vPKaiwKs3rJQ6BenAFVkGOlc1PVp0YpRcDW2YBtn8VzJ8xjfytIphDGX+rXKZUvx9HuB
         VQ6lQ3GAxDGt6ViBYwGBz7m1o+yJiE22GUcyWIKFxmH4mLHR32DH0GPMoTlULrG4hphJ
         ap0s2/Jgf2VL0oGjTEcwLbtC6NWLkt50ByerIESbZ/VLRcyD6iggFoNvOAHcNCgDwMpV
         8j+Q==
X-Forwarded-Encrypted: i=1; AL+hErG8HS1SAo8vzhGjNEI5hDsqqzyvsmJFi4b6qtMbuWNc0j9BkHu1AkKLknwqVfMgn7P/pg40YMHUKB6a@vger.kernel.org
X-Gm-Message-State: AB4q+uGc/OCZfFPt8UiI+3RgnWplwi/XOn18IhjhXZNfEr3DB4qA70oH
	d8eL7ImoXj1Jcy4kyU0d6KLCkMCfd4pDhIRqjMcHddr4ic4n0cxYeg0I
X-Gm-Gg: AZFdTZdq26i52vfyZJYAweL4yetNXx5lA5OoVN0i3LUhz7Ya1Y6VHPez+FOKIldRUKh
	3BP+LHloYkWWnyyIqQg9Va9neub6W7Quw0v6uOf+ZsluFhvK81fRJ0EL+TU7/jNPciMHgKAyDtx
	BCITetUc+u8/g5II/id+wl/iiqAH7VhngT7VTr0E95zPURnZA6dNNdEuXPwQs5YDqlntbXojti4
	XROH2Bc/6ryWEnCq7k9Exu3a+V/6TpiNsh9ztyqb7PEh6JDwifLEeZW+AtUNdqj16N9LzJ7YNwW
	CCNhawAaqQFYMgTWouWVQMo0qCkqDbYhdpHJausaH43DI8KTs8pM+TTznub4q4vIfJUDl9DNyd3
	rvYHxS6Nl91ughhzD9MgzqMvPdiVDddUWfbQBafWqgA0Ab5LbhYPt0DYPrWLAy8D9Ax+V/KeHqk
	+12FpBOYWiIWynNN8Xs46VcEpnF4hwqsVAtRU1aMGrOB7i71y2RVGNJe14zy49+Nch8KKdVLc1d
	fn4I50LvrfJ/eXwPnvBKZ2vHzXSXTDoDn3w3rGOSNMUPH3aK1jzE71j9Y3AYUYgC3NM4Jp7/hxg
	ZmGSrYlYJCxIUoCriFlea2S4xBJd7pKe4Wuav2J+dTI7vzH7u4p+GJkW
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr4388062a91.43.1798040171652;
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
Received: from thinkbook14g7-arch.lan ([2408:823c:2e13:bc80::333])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm18131618a91.17.2026.12.23.07.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
From: Liu Changjie <liuchangjie1228@gmail.com>
To: hal.feng@starfivetech.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mkl@pengutronix.de,
	mailhol.vincent@wanadoo.fr,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	p.zabel@pengutronix.de,
	palmer@dabbelt.com,
	paul.walmsley@sifive.com,
	aou@eecs.berkeley.edu,
	emil.renner.berthing@canonical.com,
	william.qiu@starfivetech.com,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Date: Wed, 23 Dec 2026 23:35:50 +0800
Message-ID: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20240922145151.130999-1-hal.feng@starfivetech.com>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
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

Hi Hal,

On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> Note that the CAN FD license for JH7110 has expired, so JH7110 only
> supports CAN CC now.

Which license expired, and when? Does that affect the use of CAN FD on
JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
upstream driver?

The JH7110 datasheet revision history [1] mentions partial CAN FD
support. Are there any hardware limitations or errata affecting CAN FD
or bit rate switching (BRS)?

I tested a modified version of the v2 driver on a VisionFive 2 using a
test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
channels of a ZLG USBCANFD-200U.

Both controllers sent and received CAN FD frames at a nominal bit rate
of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
BRS on and off, the receiver reported the correct flag in both
directions. I didn't measure bit widths on the wire.

All 200,000 frames matched across five concurrent tests, including one
with both data bit rates set to 4 Mbit/s.

Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
Writing TSNEXT and TSONE separately fixed the stall in my driver.

Are you or William working on v3? If so, I can test it. If not, may I
pick up the series, address the review comments and post v3 to
linux-can? I'd retain William's authorship and limit JH7110 support to
Classical CAN until these questions are resolved.

[1] https://doc-en.rvspace.org/JH7110/PDF/JH7110_DS.pdf#page=3

Best regards,
Liu Changjie
