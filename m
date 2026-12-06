Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536994;
	b=hiFsrItD62hWoZZdqMtydm/bYosNdpnpVbzz1lpfcOFm2CrbGTWUOnCxr5loNe3V9Ma5
	 NPqwOrhuo8RzAeNgOWC4zFTfuRhirvsqdLDr6rs5jR8ywr18h7NzBBoeqonHEBb9PRjZ9
	 bOrgx7uRgHX9CZ6+MGJkdWuVzocia90PKonsaWU5Db35tTQu7Sbz/XDwH4np/uZgPZYnj
	 bkhNwBxCNoMNOT6pY0lAu2Ob91sNjmlAF7dtON6zdQ7XGXHhTQUIS9/dpAHj1w+yHi7yj
	 2wRh0SV+EARJnFdKKlWNiJZM+FpGvETR9eqsz3EDfR0giyh0NAPQCl+qLP76NbAnRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
	b=oY1Cjhstr2hMaeIoOIorIWXtxnHqgdZTwl5RWb8vZ7knqMbkQzd87wvsl6B3wbjs75Cy
	 1rBTcFH6ffOx1q70D/1IeIaLAwbUqay9XlOs9r1MLs3Zgj3yiJeEjCGWhLlZTFE1HXGbt
	 Awmu+jB199wWGvHQZj0cCpi6fdHDffQ3mVS+EKpEuYFyBwGI7MQKOK6el6LYbv407fGNm
	 LtO2F9nKW2bjz6cox2wAXGNzTokrgrPP0TqS4oRn5Vk53VgikyAN16Os3yrnJscSaatLc
	 CpyGELdmXh02WRj625UTnYD8hz2pEmyxgu+EQcfqwZSnLRNMqPd8YDL5acIyDbXKtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDAV4Vo8;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FB0606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 06:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDAV4Vo8
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so1776647e0c.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 22:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536993; x=1797141793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=VDAV4Vo8VucmKytF4uWaaHeg2PY4sH7mTQBL6Skna+tONN7GmOdJ68LZbtXmsE1jlP
         scdzDZXqYh0vECRO9oTDnMkmpJW4YHrqRHy6Whb3FYENPGzVrfBCoAZJIcnxTJ9mOBgX
         2gyRvHNHLNEiCneWDjUSGCE91cW1coMaN4X8QWzK1SL7gvulothbA+OWxU9o5b4uXtsn
         aR74O9vJWXyyKQiQPf90/afOh28H134IgNeUVhgyyxBADrm19jBtROBskFvYiAucNIMb
         7w7UhBD4P5PNGzXUM3TSj7CRmf6IKkFQmt6QsvsWE+Hp5gDmca3mCi/kSqWe3DTWOFZf
         CNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536993; x=1797141793;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=TcbeRFFfVe7dTyRGxC5ZnFAqp+gv5td2y5PQWHn/DPkV2Vkk0AEhnuPVhWYd51kvmc
         2Y35E6BhfXmwIdiBskT2HPFCuDn6QIy8+Kz+xAKaB7YGJpAMDY21tuouyu1vJIq11tJ0
         vZzCWavJobGJd86wWhqVHQpJXWORJZG6vkNjGiurjlYd345Oku614mDFUWB5iiCM5cSS
         8mUfjuUJIHINpRPneosARvpvLhaRoiwmwcAOf06V4QoSKBgKH1gK6fH7PFKptXyLslAA
         0E6B/Thc4B1Oy94KdOFR6zmH5nnveeHLG3mvY/aXRbM4cFwpacsUrlghniOLkMTRj7Xj
         cFEQ==
X-Forwarded-Encrypted: i=1; AL+hErElgCsOvKqwKNxy0H4Bpvd9b3Kv36ZvVRu9/iSU6GvPA84zLsxAEeEO2uDeIaic0dp36fMpYouOcw47@vger.kernel.org
X-Gm-Message-State: AB4q+uHON0m2+6trAlE010mjhgNtd5VUIIXJOXAHK6NnQ7ryESko493i
	orBEFvqaLTKXgF2RcF+eWVFfY7T5Hs4+qBzcQkxWFZoPPT4gPpICcLVi
X-Gm-Gg: AZFdTZepjw2uTuuUeUZFKfuNwgmY7QwZtsc6m19DfX9Xo77yr7HqBORa581NHlexlHN
	QUaDmSKjtqI1svMXGYablb5idQvL7MxqjQe+Ysct2RR7XC7UBpG5jrTdrlxcEWumvU4JKvFcQU9
	URQxniNrboufS7kp2bEGGhJPujWJpDHh0Rqu6/YV+i2WIyDK+Yr9MpqfgWYaaFanqWlzMhKNt/B
	ocwa+Ye8gx19zbmUue8L3GRFv5KGbLQTYw4Uw8owHO1MST4rKhJipXVW9WhBu7pW/x4jJPWDUQD
	/DaOVuj3QE5PiGhNGHtLa+BHKr1M2+DsKU8ls0ugzM6KJ62x92xPrI7ZHftTJth+aGzpGfpDhTx
	AjBFbgzTdlmixoT3wAmzFHhp66KmCCb2hlyXH5DpHg6/YMr1/qoHBtpBtRC58lZ6T2oPtbqQ0Pw
	V5oPLpXZ1HrLf47CQQ6I+PeuR2cZtjeXNpaTRoszEZguWbuYbb8OGgTqKitacuxSq883StU+IdW
	Uajn8huKLvfa88CgjZNTwaVoUjh8b/pzgA5CadZYLp4s8r3xzd6/UaQBY7vIKcLlFXoVxEizpdm
	2VMLF1dziXLe/RUe5HsOKRXOeqOR2NZ1rUfqxDQqak9HN0wM76xLDWfUt6fn2hIOU9JTtp38hyQ
	DfIKiDQ==
X-Received: by 2002:a05:6122:431a:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f01ce940e4mr5999029e0c.6.1796536992689;
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm538412e0c.16.2026.12.05.22.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	"Alastair D'Silva" <alastair@d-silva.org>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Sun,  6 Dec 2026 01:03:09 -0500
Message-ID: <20261205-a733-dt-v7-11-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com> <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

> > +                       dcdc7 {
> > +                               /* Voltage set by DRAM init routine */
> > +                               regulator-name = "vcc-dram";
> > +                               regulator-min-microvolt = <1050000>;
> > +                               regulator-max-microvolt = <1100000>;
>
> This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
> There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
> and nominally at 1.05V.
>
> At least we should align the max with the other boards at 1.12V? Not sure
> why the bootloader is pushing it so hard though. If nothing else comes up
> I can fix it while applying.

Yes, please. 1.12 V matches the A7S, which uses 1.05-1.12 V for the
same VDD2H rail.

Enzo
