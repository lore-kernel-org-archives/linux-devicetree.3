Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=IBTSwllbDbJnxN0+NEawQ3ECurdCcV8JBLT1AFefMZkc/Q/vbEdjk678luj0JCiob8cC
	 SRZheemxGq9dPFZE52R+h/TbcURqTNojBb9rvO40dhJB6RW2XWR83b8dpo+ZkMZZtJfho
	 uRGsqJt/D1dUbLU3XsWOTC1QOS0MuOSUK3/N3sfB1DwVWhFYc4cP0qyterAFsoVK/E/em
	 SUcsR5FVHGWGc9m9hb5EeVUrepj+ji0MZ2t2vs4Lab6XNuwVrnR6GwM6SeeH74EkuHrcg
	 OteDDxC7osBbOeYCsOwcjwKKud36aiN0i20jj34WIl7NFDfCD8EKvAbmLpd1X2IZB6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
	b=JTbtDMqkVSR+lbcY4YoXyAEvEuKvEEC2Lb3K47yk+Ty2wr33WPi02gAqPnzyCn57JeTn
	 8lg/gsPCjv4Hla2bQB1uW89vc55iSiNaMH/85eA41Xc0TaH0uMlwq4oTJdag7ps1qSujn
	 38LmEorRSUe53YiBTB/07Sx2e4A5/7C3LZ9PqVUXzK+WkkyGAeV7FXMvRWp58IF5EYwof
	 8W/1/Awyw9ExCLs6UrmamltfvlkquxRbwWoGZZN5Xhr+AzpyHl7ZdZn2+anpZbCxcgKy2
	 qrvx1o6dYaHH8wuZNqweunx5/zk4UtIp3dOxuskswXTtry9MFOh1NowdnYhaQsK9yiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E44606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10891506f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207659; x=1796812459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=lJAAuUfj8gLH8YA30yD9/KVoSRzUCE/lDOeaTp1adp7LUZb0QLMBU8eS692r+h0jXz
         avreXoWE5xqKWss3WADQn+Qymm6ABoyr9yhjQQrrzrnUcmpp+0VwrgT8vLyzUN3tQ1Qn
         InKWVJ0u5dpW5BxigLZn9H68+noFDXEYxX+w+uEaZgU8PoRfjVr7tioSV8suK4k0ZdTl
         pKc4pfMgulsLJu/2nOqvr5sDqTdAqNGM/ARVGyv47wYIW3PNWn8TC087vKg9I02BB5HV
         bfT+ZPgozMkHWIFrWXZvFFm1elMccp64VoqssQlR245x7GzgUIXKoYNUw/nEWN0F4OnO
         fXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207659; x=1796812459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=Xu2uo32kG680m8nv0kaYpHSmX7WW+QmSxvS2PjeDeAoUsDC6sUJLxGCXrb/gaM0L5t
         MpjcbSyN5yIy7J7R/ig3Z35d1FQdgJ9Ifog5YClPTWiOtnGCKnhIlQzNOgUcQeg2iZX/
         tJpgTMRHCjSrNYq/18wXLCDebMwU75ye+mVGKQSGkyZ+B+GuetJFd3Qk0MLawkZAQRpN
         igO1mg0D2mgwNxeaIzN5H9erG0i8AFFaCOv3PksgSz+r0jELwQnvjSRFaDVKHwWMwRFI
         En4ok8pTCvES3qwMQLXzORwSOqoFnm7qh0p5uSgRv+khHXW+MLKKRrVeQN4Tz5aFB9PS
         ag7A==
X-Forwarded-Encrypted: i=1; AL+hErEQmxG5vOrdhEtQQPFDaRNE1fBruB5wBEkjKyghten0+1tcRIL3iNbke+xJNip/MFujwADIMyNlr9oD@vger.kernel.org
X-Gm-Message-State: APuU4Z9yIF0MzhoILOyp7jcbasnxHMbIn56cn24ypTwA9MHFWWHdYDaV
	za+/9vUTXHXVG3SgkMQZAhfYUAoO0fHWuqNA1BLhopLLZiW+OdtmDOPV/cIoas+gxXo=
X-Gm-Gg: AZFdTZcHGThW4/OFL/19p/540tRL3MVi+Wc892UrWFwGhyGfLzlpW4UKH5FSLlX/sW4
	jWA6re26X9juhNmLAUYoUnBDLS6tnx9CX8gu7PRFNFKGvsq2ReioxLsMNPArNuvR7n0zKxWeUAy
	+ne10fPs8aEFZ7J899uyd3Ge8oARbAzkehvVyw0ustNbWofu5ktYTyoIXPTarFl8U3kKQijPtMV
	pyurfk+OlSlaVbjq6s9JWBzxO4JD2Pl7+OAdbEDdA5Q9uTROKvHzhlgcqpMEnR7TjHdq1lWMLRb
	p3QMlNB7wOJkriUmvpOu+xtzwouQaLqK1aGmc/M9dq2Yvf98cGgoBNP5lYtnoQMSf+Rz9BX4HKR
	KfZiXSmwyLCouzSN3F39Wo8cgj3DmoDb55+94lO2QPMlMOFXBx3hYsCFFXaDCPbin9i/1WPZhbp
	nUZYwbIMpad2xC8y7e7l7kNM/SgvYY0im32483yFIjRM4UmDZYignXL4jltZdHYWHySJ2xVa5Tc
	vH4B6SrVjPWfMUVR5yU98tABlxPS2bPhKyS8feJaJ3MEFnGF1pvcwqMeuzgsb4UUvDY2VxBpVtO
	A1AmuO7JfV8pYl1kgJRisYk/OHjqY5q3yu+z91PSY4xQ/8H4mN1uogb4ckWZ1oT1gJMnB9KXh5U
	S6gGo2vQzOEkXAD6ncWRJLVTWJ6jGPeiXSQ/EP2yguTCnTyvwA9U2HUnyryjyrbjNJyMRlN3l1m
	TBSRLWuIGNMi5V3Zl9zGOBI+KzJtKrqKlXQKJ5dgXfCvpRIqoNXZczcyCh/nwbLzHWPQ==
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr88885398f8f.53.1796207658881;
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78473354f8f.58.2026.12.02.02.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 02 Dec 2026 11:33:30 +0100
Message-ID: <20261202103330.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261201-stoop-dilation-9eb0563bdd6c@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
	<20261201083900.1-reply-conor@aheymans.xyz>
	<20261201-stoop-dilation-9eb0563bdd6c@spud>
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

On Tue, Dec 01, 2026 at 06:20:57PM +0000, Conor Dooley wrote:
> > should the chip's supplies and clocks still be
> > described as optional properties on the child node?
>
> I think that's probably a good idea.

Thanks Conor, I'll add the optional clocks and supplies to the binding
in v3.

Regards,
Arthur
