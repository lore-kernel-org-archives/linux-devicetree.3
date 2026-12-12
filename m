Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079772;
	b=RKFfvKoKAaBB+9l1D0AxMxGTnygSkvSmnQM5Fqe2hw27qIY1KD5aFZVSE4+QYYNCcETA
	 PBiL58pArUhi8+I4RFDSuWHwIyOzqgAt7lVramyusrEeKs2I9rIYNmsj07cmockFDXNPF
	 hsbGMAAnPVEZwDHgcwp+VGAL4+b8NlkJQPVXXwuHIi5gSWPsJQ547Wvbzp3LF+2I9Omm+
	 ESmBY6MTHZD/azodkLhYF2s34gJH/Vk8B5rfiiiRXVOWNdHr4/CZF6wNTITllZSqvBsPV
	 c8RCQQ3gqJd9mdmO17aKNHZFKVO3QbKQKcgwe1ECmANCdWXxvzIDbn2GHWSEZ+G7A8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
	b=qPKPhDV5gSEIYuwoC3LAeuAWYQEOIgPdjqIhTe4tYRljlc7zxUD25hXXU+migkdthLHW
	 5vGl1AByktn8lTR12kqMm9Kf7AHNZKmeMkWXgdy90knKm2izJAYfhfzGfBqd6T9pKBqkq
	 BDv3QgXsgfsDRsTnyHzNbaKcArhgOs7gUVxYfaTNHU4wIDA33b2o7I5F3k+bh7zsg5pq6
	 kRfoFiO00N2zPsMRsnrE3nWFKhr7L8w6zNSxtEBpevzmaq6kkSZTyvMhgpUFaUtalLIoM
	 Lq1YvVYUwMei4SKbZK2irFdmwi2Msr1d/6G9SCwKchCtqlre0dWZt1TslUyQ8wXeRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOec3Vn9;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A7F606A32D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOec3Vn9
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so249840666b.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079770; x=1797684570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=YOec3Vn9T6VPV5hgZ4H1VCa554bk4EzEFJpAOfrHS/RoogccwhotPdk0yKGZwZMGE8
         dcd25II4g3Ryd2orXLFqYON2+tbqnUXcUdksw+WtSJATT8SEUPzhmOQ9/Oot0dI7IFMD
         Iy03jE3A1KlCs26VeSyOKjRy1RCjo2HxAjnaGbPLgIs92Pewcs1Q6l+EpeCcQJmt95Sj
         Zu2nnt5Ugwo33Sxr33wKjXod6l96gY/m2c6dREP0Ep7tp5ZLvDNaQ9dfaq6Xd2KSGxVN
         C3V/f5hleNb32l2gorlL7hYanpwpnuTu9qZQNJIkuesFWsXyoMNv4OLYizjQQhfoPuVO
         0rUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079770; x=1797684570;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jAtnT7Sy1lGiYxM05rP/M1BIRIGzozdA84c8aiTdJ8=;
        b=ScrPOskmCJBfLj5TDBsUW8JFdSqb8eivNzSmTLOsUiP4e7aFK4Hjnzeb+jbaAY9TmY
         zV4jGzjgCQ5o2PxZa1WLL2OIdFe5nUeLaD5nnSmVA4KFWYjQWnSQcurMsxoyXN/bSXhg
         rCfoZOBwB25RlPU3SpE23Gu3Eyq8Pynvv7wgycjuo76ARaGJLDVDKxLYLQV2Ofbw9uYK
         7AFo2Aacrdz+8LQi1WGsz623svs6UGYpnH+jkqATffnWyySgT/y0/aZk0VGCMG2nm7Zb
         t8abYh1s6PUOlVU707Jvjmm1B8cW+jdwD6fSJ1EJ0uErKm8CoCOJpXszmamxUQi7aobx
         NE4w==
X-Forwarded-Encrypted: i=1; AL+hErGIn0X+07XWNotVMI6ICYuvGvtyOFGS9jWe9wB4cPlfxCzRVEthJXhJJ3+6bkIm+xqqqqwcyhOH1V3H@vger.kernel.org
X-Gm-Message-State: APuU4Z/oRvS9hBw3yf/293lA/pNhkYuWTF+xVSRSZCM8wwlwHCOQKiLt
	61meJq20KeDihIXQo0RvB7GaxGRI7LM36XOSjKdh6isfk111yLg1wXK4
X-Gm-Gg: AZFdTZc1wWMLTyuACQotM4GCglADX62S4P9c0F26iZ6eL64uYHNCAiTviByTS0f9a8X
	Q7H98RalXPodD61voGZOgbUJc3ihjlHG4RkQ5+V1qacGLlFmfOnYTBRN+7/pEgLqqZdV0IkYAls
	6jARUf4S1pVImEJG9oXgZjaPcDG9wnk1d1bGYC44QnQALqzXE+WMzeNaTxHDwnMFf264QcZ7k6r
	nmBZOejNatcj0TJ/WiYMceN3qKhn/1or/rj+5LfXTOvRJ/Zjg+udL2R1dQrnWxSm4uC2sIopoPn
	+FRW22MMlAhfYHthIlT40AQY4XgSFpOFe+tyqvL6ur0ZBDpNBqhKQBoyPTEvDu0Ybo4tWCRIoLH
	6ubfvVGT8e/hYV2vWJo/3/R6uG8z0XbJgXG7ZvBfjIJj7BPHILOu1jAenYKEzFqtpnB2GQs6LYw
	Qyy2ewFNFl8KntIq121MDbPhu96LJ5vEvwZFQARty4HQ9TTz+ewwK9n7TglJkcjDOSAZvn3vTKL
	15NbpjCv9kOj7y7n4cL+AldE2zzR9MHV8D4OvZYDtColbUx76OZBRsW6Io85vOoaNZ8o2m/JEDO
	Xc816PqDX11LCIL40ccH34DYtF1+FDPYKlGF435YlUpTfYZfjU8YFhVy5x/gnPffB6pKlefd+g=
	=
X-Received: by 2002:a17:907:394d:b0:c55:9a54:405a with SMTP id a640c23a62f3a-c55f39d70e3mr55266366b.40.1797079770034;
        Sat, 12 Dec 2026 04:49:30 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aad925sm185712366b.53.2026.12.12.04.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:25 +0100
Message-ID: <20261212124926.1492672-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262109@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <sashiko-outbox-262109@kernel.org>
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

> Can reg and sts be used uninitialized here if b53_read32() or b53_read16()
> fails?

Yes. In v3 b53_serdes_53134_config() checks the return value of the
DETECT2P5_CTRL read/write and of the status read in the PLL lock loop
and returns the error.

Wadim
