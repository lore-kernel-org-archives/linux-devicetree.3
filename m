Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118882;
	b=S+XnJ2M/cEaO7AIhEDjCankLO15ErDqYqWGH8b8qir9sD3rM3SH94r6wUePj1Dh8AZCD
	 VgF9evLiSSwS5d4G4FN++Ccfe2CzFY2b05toJcJI2YT7hnh19qTZ9SxLGGTMvbze96Xl9
	 Vzrh5zLGg3c7izeD1VhLgW2+Zr2o7P5IzMBR3PA3jDcY0CuU3Ua1mHX5psCnsVqgPcGGh
	 WbS1GfoKx1YkIboDsBja1aR/g+5g/5kDsobsnJV8xzAk/p/p+Qav3g+buMiZsEiy+8fsT
	 +8B+mDu5RV1+6HuRwpuoWUWcd9MPBaXFzdciTyh/X+l5u/KUxAOu9mF6rQevAbc22Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
	b=E8wCqQoNLStlwfqirdckVLfwjxSP7U4TlXB/TkzVKsFTVgIeoxmP0Wwz4LvRBM5BU+/X
	 TcIEcBSacO2Ms4c1zDzIWPqfK37GiWIx4pZGzrsEMHeLoxDB3QWL4NPNXWH05A9skgXN0
	 16tNs9LuzAb70UWJ7A5z5K8Q5Cs+MW43a5b/cLxfJY3oQRx3clO0/0Hh/bPxNNhcaBy9v
	 ndfHrLggpY1NXMU3ZcuBb1YvJyJ5kXfctje+2224evXRMNSx1DYdNxZxhxzXLf9NRizST
	 uJ6IzBxvqzBn+6hEx4hVBl0M2cfmvABDJhSJHoPztsgoeBUDuFLSoWjZdE1k4X0YgdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Kcet1S5o;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD7F606A339
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD7F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Kcet1S5o
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so5251936eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796118881; x=1796723681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=Kcet1S5ogaydrbnmoc0DWJ74s4v/sW0Oc6Xay3wd+cAPh+pZ6rlsLSYj9zKklEw/CA
         8dwSE7SlWgGb9Yf3I8SmUmouL7FeR3/PBGqqCX4a+91pieQBL/8YoMsrfg2ZUEndObPe
         Rkfj4xaVzr3bOIN9yJJuJ2XHk/oeWkPVYKVa2sLW/SJ7HQSlhOK7syTd1pyK4SrQiUSm
         ldJ4Dzf41AViO0Zvh6c1mDZgB2iwE9+NFrFK+uIC5jtzXoVjlxlTs0F80byBuNhtnTaF
         QfU1o30/1OEGJlH/1/EtHGBomyP/+UjP2uj8HpHiK/jiIof9uQV2g7xXK151OZ2KDIJp
         tIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118881; x=1796723681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=U45fOMFx0XxVi6/at+J0Nile3/dQqrMi+w4ZPP0+0ptbpbEbRpDyEwbd5Dpb+ftYJi
         TtANy9+OhD74tWNrHDO9y7iBdqKpEITGDoJt4TtOkj5BMxZcmSK7GqLgjYqr2HVQku/W
         sVvHkNyMDUxhR6eCaDuWwYiYk0YeFZ6WgapMc19RBV0f+XE7Lm97OINW7/bdnhDIGn84
         a0AhEwIiBM9hp0T8qYxK/XAn1+IqPUGW3m3KEDGbW4m6gDrqc1gy1axEoDv40NrWZrDa
         YnSsv3GT8vUbdh7r5KyDLDsNMjUOYmn+G6GWx/zw8qnaArO0IkavOBpJpR15xNOCUBJg
         rjDg==
X-Forwarded-Encrypted: i=1; AL+hErGv08EwMqfU777tGg5XQ0GRPK2qfKdWlP8cNlVP2XWGKXYVWHbRu2Uz1NJCIaoc81t7G/YMF/sYJmrq@vger.kernel.org
X-Gm-Message-State: APuU4Z/5iExJjz4xmcogSkNKmt63qEPYA2iXx5hNUwhRl3tewd3eUiDa
	ZNi8eOs5OTPlPURFApKo4rSbYb43s7sFXQ1DFkT0W1vYL0KiaJE8ucfoD28OnMA4jeU=
X-Gm-Gg: AZFdTZdQCbVCWMPB0+vasJcbfZCp6VzWpw6J07n4TLECum//VAGNFFMsMZqSAso7TE7
	RcDb8g6v/2g44hRMn0O0cdP4liYf5zqM0Io9/R0xPHdbIlcKdQeK0673jtoaE7M0whyVzeArGpN
	D8mvjf5NHLDz5rwtMg9Dkf7ByUMo8wyxBB+7QDRE5nVoerAPgz3rKV8/m0i5eGlM6jBBHEZpVaT
	KzSCQy0iZpqMU/Vt6ra0vwyz/U199kZBZ1W7AFoOclFEKZfB0BUxPM4uuBJcKyBkN8sFY+Cfg7X
	xHGLw9918UttVdK+2LIIb43l4ioNW0p6kqNZRgauxqpma0FBzpK5NzRywUesFu0qmNTqhx7hc91
	mIuJeNAcWJpIpYCBkXxxHPCWNVFjIHHqP9rmuKlWXUOhD3fxgKCaLUdKS4L13RjpyoI+qZV6B3y
	422O8iUwXD8yFTzsX7+VI+11s8z/36UuTRL1HlNLXUmKKw09PXm62QC6dii4QScBe91TU62f2x7
	xQ0KlS4pNf5fjmgI3VhReW14EJMZEfd8hcyf54mJ78JukrFaCdGbdtGdbp8PU/BUk2cQbFBvzzh
	BuKiKMt02Und2HvS28xu8dGuvKM6pITKgrv5S6+wcGMY
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr42037701eec.24.1796118881150;
        Tue, 01 Dec 2026 01:54:41 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm33746862eec.27.2026.12.01.01.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:54:40 -0800 (PST)
From: Leo Liang <leo.liang@sifive.com>
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Zane Leung <liangzhen@linux.spacemit.com>,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 09/14] gtrace: Add RISC-V Trace ramsink driver
Date: Tue,  1 Dec 2026 01:54:36 -0800
Message-ID: <20261201095436.1913501-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
References: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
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

Hi Mayuresh,

> +	if (wp < priv->start || wp >= priv->end ||
> +	    (!wrap && wp < priv->prev_wp))
> +		return 0;
> +
> +	if (wrap) {
> +		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
> +				  RVTRACE_RAMSINK_WPHIGH_OFF);
> +		src.cur = wp - priv->start;
> +		priv->prev_wp = priv->start;
> +		/*
> +		 * There is no way to tell if trRamWp wrapped around more than once. As a
> +		 * result priv->prev_wp can't be used and the entire buffer must be copied
> +		 * even though some data might be duplicated.
> +		 */
> +		bytes = priv->size;
> +	} else {
> +		src.cur =  priv->prev_wp - priv->start;
> +		bytes = wp - priv->prev_wp;
> +		priv->prev_wp = wp;
> +	}

Consider the following trace sessions:

  session 1 writes 60 bytes, no wrap, WP = 60        buffer: [0,60) = S1
  session 2 writes 70 bytes: [60,100), wraps, [0,30) WP = 30, wrap set
                                                     buffer: [0,30)  = S2 (end of it)
                                                             [30,60) = S1 (stale)
                                                             [60,100)= S2 (start of it)

The wrap path copies the whole buffer starting at WP, so the AUX buffer gets
30 stale bytes of S1 followed by all 70 bytes of S2. Nothing from S2 is lost,
but the output contains data that does not belong to the session.

Could we reset WP to the start of the buffer after every copy ?
The non-wrap case then always copies [start, wp), and a wrap can only
happen when one session produces more data than the buffer holds.
prev_wp then becomes unnecessary, as does the "wp < priv->prev_wp" check.

Does something like below make sense?

--- a/drivers/hwtracing/gtrace/rvtrace-ramsink.c
+++ b/drivers/hwtracing/gtrace/rvtrace-ramsink.c
@@ rvtrace_ramsink_copyto_auxbuf()
-	if (wp < priv->start || wp >= priv->end ||
-	    (!wrap && wp < priv->prev_wp))
+	if (wp < priv->start || wp >= priv->end)
 		return 0;
 
 	if (wrap) {
-		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
-				  RVTRACE_RAMSINK_WPHIGH_OFF);
 		src.cur = wp - priv->start;
-		priv->prev_wp = priv->start;
 		/*
 		 * There is no way to tell if trRamWp wrapped around more than once.
 		 * The entire buffer must be copied even though some data might be duplicated.
 		 */
 		bytes = priv->size;
 	} else {
-		src.cur =  priv->prev_wp - priv->start;
-		bytes = wp - priv->prev_wp;
-		priv->prev_wp = wp;
+		src.cur = 0;
+		bytes = wp - priv->start;
 	}
 
 	/* Keep the latest trace when the destination aux buffer cant hold all the data */
@@
 	tbuf_to_pbuf_copy(&src, &dst, bytes);
+
+	/* Next session starts at the beginning of the buffer */
+	gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
+			  RVTRACE_RAMSINK_WPHIGH_OFF);
+
 	dev_dbg(&comp->dev, "Copied %zu bytes\n", bytes);
 	return bytes;
 }

Best regards,
Leo
