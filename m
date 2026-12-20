Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757631;
	b=jk5QgknHgobPutTl7lCAAhpKTsgtrz3fmVAtGuelbwPrBqoQAzfcLqrNgloWiCW2xg7R
	 Se3oJKndFNBI2XOrbmq6b09i7mCqYyjk4QqMD8HDZ7ysgA7t4lRXKKKlnmz2AoKwLlNGj
	 eNFiPj4VSvMGX7L//LqqVjmCXydzfvOkzk8SP6g4OFxKzAV5xf7qyPHSEmf+F9Ee0SrAm
	 yvnoUmsBzBPk0CBJSETatKPpryaH0Oax6e0Pj1d7L7QLISgAH3Q11D+RHbgTGBdhe8HQL
	 K3asYi1tiCieuDkfPbZv4AsY9g0AfiIBlAgsB8mxiLRn07BXRw6xcBNdDcwWl93wMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
	b=C7RozWzF/Cm+N8yXKrnFasyHGzC85Tw7uozsSZwrN5X9dTsBe750mH15wAfMy9OFVDsp
	 hzCAwdhD2Q+UaZSAN995HO9zcq83p+w4otcMXi8zJza3Hlw8LRwwOgHUAqSU9rGOAZK4R
	 fpMPT7JBH+uGGEqVSZdMy3gRXF6bLDALtlv1KifS5ofT94/3Lq6tWU1W7J7gzZbMf6RZK
	 trLGWiC4lpy4jsjKrqoFkD4uYaLMjeFA0M6fZVKHmnf87OrB+jiMYUbRW1pV31q0ftddq
	 jejzD4Gt8ncOXLvDapG31g1iDXX8ok0l4pIAy4D6SAxkHzFTwLbQyFbbAQ8v15FHHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZyU8zoQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B7F606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZyU8zoQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a43c0b706so5511029eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 01:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757631; x=1798362431; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=vZyU8zoQ8xaWUfhzLras/B762hMiAuPiGQML63e1C+66uXRtaSf5O+fyginIeB3vMg
         HkBtXzfGn8c99ZzrHDvq5GmArbQQbj4NOm+2lPb2cUXUL33moV9fw/4K/xmAJkUr10Kd
         kY5GIJ4vYSYRkT0mFT/TyJEDiyzszn3U9qFYNJnkp3vMctEUuxMJeM0pK4paKLqzpVEp
         K3jw1gylDgU8E2opri5Bur1mvEBfor7GM6ZrTLWt7pVua4y8iZurnE3TS02369usgiKn
         BzHzoTem/uN8vUhH8fS6gHAENHgm3NmcaAH+Wwze98gAI0djrWTkX8dBqME7964PD+Pd
         mm4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757631; x=1798362431;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=SSJ2lGCXYNezuGwqQCptTr61Bx+p7Gxo9Bno7/29CR99VOm8vOhi4p/adct5zsSjYN
         nqTAF2NFL6DvmwyCF3/Wv5JCzUlvkBRWuJmO+qd7JjZU1IEmw7KnO8b7feMYZkQHVqKh
         BWHIzCSIvAYE5/CTpWaOF1Q43+wotdrRiouf/YVmF1VPYnWGLzg33jnqc0zVWt76HL7I
         T5BAZz/nzB6gBOUimABqZ9H0NPvWfoma6LqcFE0cUd1PtlJ/tyPEqnWaLSQiaKemk4Uu
         g0Id9ozQeqV05YoZRganMcK4BlHX6J4KJE0sCEL4rUzS05S63GnK3raCtJd7rMnRX9fW
         R42A==
X-Forwarded-Encrypted: i=1; AL+hErG1E3ox+K4vpjmWzH3Zp/+M8oxXzIWSGDjq6GtVvUeJZ0IYVQ9CrEqXSp/uxi5Fo/vnru8LrIHVEFv2@vger.kernel.org
X-Gm-Message-State: AB4q+uGvHPfb5dvMMK/PQ31SFt5h3jrvprK5azk5y5Xp/z2fmsf8+ObR
	q037rX+DXApA1XdwidXA3ZzP658L9mtoPmEMdezNpLyx059H4EkGCaMY
X-Gm-Gg: AZFdTZfjyW+LtOnrIO6S4axhqTSPH+NEksnDdBkjPsupT9/AyCGbgU3dMSNCpDfw3st
	cKU2wRudfbt3BS0tvfTuiFdcLCILhvinuOay3AD2vKac/BJ0WmkQtaVXfiPZ1P0zXo5VwvGwocB
	LDXKtFL7btQMSRp1CzZpzA9zcE31Vf9lxEUoX/X3F9sE2UqM7xGByghegauXhqe1Hz44uulpgT0
	UIzRojxizV/F97vEriuJLasOOb7t4OJFAvt45iZlTX/P352bNp9bdicZHj3fVHH/JI7uGO43FGD
	JxmHHUKUwDzFvlc98wSIF9IoMAcUfcFLWX45nNnMHvpXzrCzmZXzREQkYkEvRxWTSEIjgDUK3Xq
	6j4O9fyApSac8wmyFrsg/7EnBVe4m6FvnFdolUE+BzeGaLrhB9IvVB68DqMdqe1dghXP8mBXE4M
	ezOr+5tt/LMGGZsB2RmPqGDPE0hPctk2FLKnYRU/52R5lP0Wfq6rxc1WQVOkk5tXo8tF6XE2mvj
	XGtPEiFdGG90oIc6qR1ej8Gi6Uf/7EsYi0IFx9CC4rN1gjN/FIGdE9ktTbIp4ico7Jn4KKBrExb
	LVjTTa6cxOKC+AEqxTyn63KYkbPdnSqKouXKtw0Uc8HyS9Q=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr6498757eec.9.1797757630485;
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm12987779eec.0.2026.12.20.01.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Date: Sun, 20 Dec 2026 17:06:58 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <veoeubzircyuzsoccr6xmophe2buaoggmmqmrzbfmin2tjswg5@pviyyqsg3ffv>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

Thanks for offering to rerun the load test!

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

The 1-2 ms delay in get_temp() is for channel settling. The driver
waits at least 1 ms after each write to SELECT, including the first
one after enabling TSEN. I couldn't find an auto-zero settling time
in the K3 manual, so I'm not sure whether that delay covers both.

The downstream K3 driver[1] sets CFG bit 25 and then clears it without
an explicit delay. In v1, I set bit 25 before enabling TSEN and leave
it set to keep auto-zero enabled.

Troy, is the 1 ms wait after selecting the first channel enough for
auto-zero to settle? If not, how long after enabling TSEN should we
wait before the first valid DATA read?

[1]: https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c

Best regards,
Jiayu Du

