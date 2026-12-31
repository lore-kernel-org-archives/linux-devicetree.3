Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728092;
	b=3pcMxw85Wn3u/IBErwACuyzG07diO5r8zq4R4XDgWl8baRO5QqPzBakd0bbJSHgQvjCK
	 NxFUwD7cAsv3XW2mBW7D8EamPI9UVVfrwaoPK1qAQzhIZLymkW2n+oX6tXZbyBjDySVpY
	 u7U2ElavSXCPqt7/bGiQzb9fO7gxR+EGQJXmaNgBD/fRQEAwe0AbYxnMXxjbXRzDEiODT
	 wTEtVu0h5++NW7gz2wAckEs5tzJZiqzWl5cCef6yOF3em4APcHQQnhhl7F9BlVhFTmRtL
	 iYUsn3NZd7VELA4bQxomoqYDoyeQcIQsDxsJIbmDigkcZHnp9YWs1bfHtiR4U95xPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
	b=byfaKYTGm1mmbTlPpTPYYQDxW+2wWz18kxDV5q1ceL5HitwJkkqCByyRvJeGAtfJT0U8
	 y3ciFzOraG1xPtvNQ+knTsZ1GrfxP/bk+SUV1v8mmLayfl02APG/FrMHPwC6HbRq4PHq4
	 b9Am9tOfLs2Daq+kEc37MHG8ntyF62CiZs5D7+tqBW8NqOHZhaNi/9TmjTAhJbAtlYYNa
	 oDl5JBtcGqskfw4hA+zWRrEYcioubyrnPMlxHctDakklu8daf9ff8tAOaETdN1/Mz18c+
	 b2YHROAIAwhRPfZidSm1aDkGjfYq3WbSmrxP6sYGHbH6m2Ry78IgIHhEWvQMkeh50/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77831606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77831606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTyEX7gt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2051424f8f.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728091; x=1799332891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=YTyEX7gtVYi8FUZoXiWmrA08GrwjXMqbqvr+XQJywfb2vbzQIQXpASnmk54fU0m/rF
         OHdlXQoBgA4pjSQ18YzSV/oV879+PJukQvzP5pizxFwyOaiU3et1or68ne4TH+ardl8P
         SY6jKvaSVD/rgEjKV8GF2I5F6iezT4Vo60Iwnb5uLU9BE0Zk9SwPK0LbEkx5EW+pBtGu
         +Sy6PnxEnetLE4RXc4Bf5eBY05RrmUmy3pdvvSPvtw5wMj/x5USls/kS+vpJE5oxKYJv
         6JpziObuJulPAR//vWYzNdFOuArI3lHFgc6hR1ejaV6O9PQJTRkcsnqsNhB/GcOuykFd
         X92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728091; x=1799332891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=E2TPMMmTWRc8WH/5QQu6kRm0ZG7FBfR0Pt+vtStNr8ErUEP4LVt7ngqqoodvooUsjC
         O9hbL1O9FHGl02V6svg47YoBWLBaPmLtrgflIR3WE9i18agUKG9JX4e/U/9mit9DUeeu
         59O5JvuX7KHRKT20TgeiKVZt4yzPDPNG/mC3/VtOA//iMcTNUYsz26ugs59T+82WKsUE
         GV+Q5GfTIxYO7lGe8VPPTL6Pk9m7c0kQsg3Q0pb2PcIF6PCnuGme+QIv87OKpPnOrrTg
         FHMzc1cAf4Icz03xSSRpHv0/BA27FMaZVqwmPfUh+Lm2DKIcNB/Z/x4/NfAAZQMWE6hq
         J9hg==
X-Forwarded-Encrypted: i=1; AL+hErHXUPKaNh101OrSvplRAImxd8jtyin/rxl+Vbw4IbZFWNE5m1CM5h+Cc+vBUDB1LY0m9JEKpaM28BnX@vger.kernel.org
X-Gm-Message-State: AB4q+uHdTKqC7b2yIRdIBAy5SqCaSGisHMr13S2/UmRwtFvsf4O7PtM3
	vpAB2Xh0WcnNq8mMe5Mwp5bwMECGM9u5+LJNyS3snjFZznhpWvzsn3Ay
X-Gm-Gg: AZFdTZdfwnaT1EO+yVvWyz03otuBLotwbqzy9nVy1iyN3MWL9LClQLuar89TEVgguEe
	yRJ0jdSb9tFVfbfvLuzblyqzNaAxO8dqEbXhbyic7bwfJuopEXc2dP5v0DDJ5sPkpiIDjUrnTac
	5v6BYA+WKHlfWnPyDDwGFM4BNNeV1MLy/n3jMqsMxLSRyHqFkJd7KzO6w0EqA0EgE4GiPb2DeUy
	szyC8snduV2rT0PsTGL9YbQUwNf0QVupxZoVH9/CZmLwIXzQW5amEO+a86kIzaA//jd2zx3i00n
	FOYOtm891fC4CJy/WAsywmlw6C27JCUpt09NCuZhWxJfdDKqT3rW3jySgenjTvhBbtU1eSOikXx
	0t83DwOgkndoRTWwfdKNZMs5JuxjAXCW1lZO3ceTzVZL/mukm45IuvSQQTZpxZQ23z4kBzZ+RHd
	UMyzMW5rNUFwGVUQ1XGzVA94IAV7834aD23eAJZUw2WnRttvnsp5kovyLq24+g8yLnxiwa1/Gh0
	Hfy390uSNr5dUKFlmFaqz1+0Fz8rTijiag6sNUYfwBIXcsdX2gICf/hx5VI+jm50p4c1PlTRezp
	05VGNoDbC3oTIgkKtz17BHP1nwx5SH+o4FYxfDcdeJ2Kem1CUeJm5wjdGRNuRDV7mS+YgTQFiQu
	3nhYoNK52t5bfMLGNO1Ow2lTBy/b+NyITMUtOcHWxDaIPpfVXd0/kOw==
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr46161494f8f.53.1798728090747;
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm75844127f8f.58.2026.12.31.06.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 4/9] tee: optee: add RPMI shared-memory and parameter support
Date: Thu, 31 Dec 2026 14:41:22 +0000
Message-ID: <T8-RPMI-review-p4-5f932228c0c3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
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

Hi Amirreza,

> +	rc = ida_alloc_min(&optee->rpmi.nonce_ida, 1, GFP_KERNEL);

An IDA hands out the lowest free ID, and the nonce is freed when the
parcel is reclaimed. So a new parcel can get the nonce that was just
freed. If the firmware reuses the parcel ID too (I don't know its
policy), the old and the new parcel have the same global_id.

The changelog says the reuse is on purpose, but this is the collision in
the spec text Jens quoted on v2, where he asked for a new nonce with each
parcel. Would a counter that skips 0 do? I think ida_destroy() and the
branches that keep the nonce could then go.

I only read the code, I haven't built or run anything.

Thanks,
João
