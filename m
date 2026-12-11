Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017754;
	b=Sdb4e921OARczGb62QiY39AEieyixJEnO1zahKGK2alnzsm3OYV/Z0fNaHYQXJYvtIsZ
	 ad0YQlIqXsJyHwbN5EYnteUhIqNy6mF1AAOS8L6DlWzX541XOoGxTlzS/h/NAEVMSDatb
	 MA55rgpbX4aZ8DKiYNIUTUO0cEdunyRju9ugdRfax0SKtntzK6A6VIdr4Kk6park2yn0s
	 0luoMGT5Phckd2VUUPBFUVUwfv0tX/0nbzCCDThSwVUgu49nvFs3DafnatjxIExKGGDuC
	 2jjRDx833FDCbrhN15lC3joXouo9qbCZopSOWkjHg5012mV3mJnn90qW1sn1KLGdlZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
	b=XJZxBOrAMBsUTNH2+Tgz9oa8KVmWpcEWqiZCvZdBA+QoI302Kj6zk2gozNn96n8fzVlk
	 /Kz0J6bGlXPYRmfQJPAyaVCrn1aO+yjUKg0ym7hpYJz58RNaMSyP7XTuIWL57vdr3vtSm
	 0zxNfG2tl5RaPBEZceAKBQXeWpF5VArCxDb2Q4t48JPPPnP27S73w25HT1P+wG6CHvwix
	 FGw3i4+uiUadUgKLrWpTrUh415LYywrjPSfkOnJQm4aseRD9HpBlZ+8Ah4SohCGgiS/99
	 F91zIbZeBLQUty/r8MqV16fWTWcj9UermBPf/xNcOy4Ozkt4lNbM13djk6B9wJ8/N3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQuMDVod;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0D0606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQuMDVod
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so11602701fa.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017753; cv=none;
        d=google.com; s=arc-20260327;
        b=H16pL5P/EzEaNnDApxo+qf/wWGhxkQLTAsTZ0A6P4rnI8mfJ82uLGSFGJO4Cowt9jD
         yYbzWloKCH7MdUKjPzl1WmBaoHKlyLOz8GqkoGNwjGSNp2qznvahiK/tFUZ8A1RFOEKJ
         l64Liji7KF+Mes3Wn3pLWV4NLFTDVyy+Xcz1DSUBz9hpef54QF5D+0RloJDxzw0RgW4u
         m17up1f7sSv79PRPWGvAtf4p5vCOcZBNLyIkH93wlrjItCcXvNkWnC5GxljjQNaRJ6yI
         bdw3rZwDLQ2B5bqVsTAi9xEP5DMWXu0poywwwZ91/OKLDW7gMrJehYIbM6qPeTxJUqtu
         fA4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        fh=AFhe2AC179EZk3if5f6VBLrWzY7rnRb9jtoyW5OLQKw=;
        b=mh+jXf0eeanixz3VWW99wi8xInemflJ9sHSldK6g8Zo67VzBVPpyUYMmzAaLOKCDtI
         AnmfMCmbW+DAevfhqOcBGRW4qkP2K+K9p5m3paBZPGCUs+RFc6WleiHIQiF3K5KqFjy+
         mI9A5iFPwAaJC6EpNIT+f4PtmxWKPx3khVyIUsOM6w4X8X/PE8yfFOZ87k1T8ubBDQnf
         dPxAIxw80aHB+EoXIIJ2q2Ouh1vWdfVKmJXfGlPp0R4uSReOYwfSwWfgiPs3BJI7QHZZ
         j/RJC7FdsJuyWuJRJkH1kNZYHD968VQS84lH/3zx+HSmBX5Zn7sYi1189GZkvwNXkaqT
         /BwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017753; x=1797622553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=PQuMDVodHFQ9iC9kDRYadfL2LQrJgD3FGY/50tcLFLjHbUEN2gv7CIVsJ4b2ppAk4v
         ed7Vgkbc/wEdRZTVOnPs/pb0ORrRqBtfuVoQzIprD4exdzcqSImBVTw6QJeNPcxFcVsk
         Wt71CZH7b2kwx6vyn2jbLEbSR5QjeY/6/Fl67m7T29FrBQpa1ZTghynhB941LcBbfWXs
         uqgz2W/c216hwnnaZoyiAo3jLA9zU+xWxYoDIFhjeLjmbmfqMxF+d78F/OQR0tGZx0AZ
         DLD4d5lr0Dyb9RwwUKi4onNQR3US8p2LLLepWFDzYlNNCspQtur05BUp7DMYKlDMOPZy
         dXPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017753; x=1797622553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=VlCr2BBto7dcYfR9yI7gwPBEuJtneGdvhfbIZMHhACk+pb+GhwxBsaq3RMFqiopoDG
         VcNwXy2YKWd21xJRIp3s3Xu4Mso9YuMpp9PBNxRh3F0+zXrTWvkRiNxNjIovdhVfVO7I
         g/4yfMFzGWJlSGlPRyihKaksVqG0XsyY63Ko7+4Z0YnstH0cdvMZd9ffgj0MpaNgbkqP
         6zzocUJSnY/laKJdxT08oPAGpChIBCw7NG+oVfBEu45eevs3ABzxf/OH2a80zv5MShy6
         eEBFfwySwWq/IQOPbOTydojyd6oEEvpt8lj2iNF8RBSM5flf7p6LeextsiymrfMSh/4v
         /ONQ==
X-Forwarded-Encrypted: i=1; AL+hErGNqchGmj08vX62tzGWWr06wYQ6CHjyuvFeR/+00e7IMRSx2kn6hO5RaK0JXf+aImSrGBzIdTkAFcie@vger.kernel.org
X-Gm-Message-State: AB4q+uElx/gKGv/25qEETJ0uRIfUt3mzLybviwoURaJu9r99TaX7Ug13
	ixwxQBLvybVA93alzHGUWpq9SFK1RWrhwOOVLdWx+kG5mMwWqlCMZe3jwjGbUSEbds8BGWS+X8A
	dFGAAAsvX2klpOuuOq57rRz3IvGmKt5A=
X-Gm-Gg: AZFdTZe7JeQi+MEua4xF6bpeuvzswlqFoJwxttxFbeHnJqCLUZkW1NaYHSKRANzqzUY
	22RLtEjCgSeW9yR3dTRBtggbOljrhkPvqd9eSMPZLlGdSWRbrK5L4lFZdPxuqAOGLq0GYbuVD6b
	RDJwkqUpNWxbWucMmC51wIZshd8SHwYKVw9oGV/nkr8/pcOVpJ2msK5ufd4wjGgc7l3dvmGvx2V
	jk91p8ntVe9Bd5SKpTiHW0gPxtcX6prN3NYQSPypc5p02hoTpaZRyeeMys11+ltahthIWKTX5/H
	DKaxCAZopP8x7N9LkJXu12CnHswyba8qt1Qq4E1qxlPiJ9rb98jBpHB91eqhfJthh57I3R1zgDF
	oRn8Ez8drSl1WjPtbrvfhF5eh21Ba6eBiKvEibqe+g3ihbuNVY+L1ufUY3ICJgZ2NnsQ3602WZC
	f02yKIC4qzV+cHuesJOCHYxqL/GqYRbpAIODNoMi8Y3QRbXDc=
X-Received: by 2002:a05:651c:a183:b0:3ab:1639:9a75 with SMTP id
 38308e7fff4ca-3b2ac9ce9d5mr8621291fa.11.1797017752401; Fri, 11 Dec 2026
 11:35:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
 <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com> <axxOOgt85PIwkN9n@SMW015318>
In-Reply-To: <axxOOgt85PIwkN9n@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:35:38 -0300
X-Gm-Features: Aa3M54rnq24s6m3J-74OnSAjMLIKJZmgr8mox0XKmqQS0cQM3_jRgkDYYuoV_C0
Message-ID: <CAOMZO5AKXzefz9sfgrtg0NXdDiw7QYwZ5sR328fv7BMQBLvOsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:25=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> If remove phy-handle firstly, which should not impact because only one
> ethernet-phy node.

I disagree.

I'd still prefer to keep both changes in one DTS patch, just like
Russell's commit that I pointed out.

We're replacing one addressless PHY node with four candidate nodes for
the same physical PHY.

Dropping phy-handle is part of that replacement because it lets FEC
attach to whichever candidate responds. The intermediate patch would
leave both schema warnings in place.

A patch that only removes phy-handle would leave the dt-schema
warnings in place. I think the DTS patch should make the complete
change in one commit.
