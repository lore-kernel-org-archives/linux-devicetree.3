Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322873;
	b=yCqnpCLjp+0TSbKiDqj/b3ik3ltpCDgnbJ0ttMjw/mJ7yXw1BjkEixwi8rKTGj6J04pF
	 IUlZQmAJ50hbTa4TmKV1UfhWBr00HGthWlZKE2cGRvmUm9KZWoqNdDHX4S3VDGY5dnEqi
	 yoMoJs7tagG2nhRwScYLWIh/5+4yfL2PyMudjRaha7BIYUqTg8DlcwI7MORFYBlgXWd7j
	 bX1Rxy8j7URLL85WxyqO0umhmhl56rSarndzt+6tAxc1NiHW4Rqfy0vcCDAQqW2Ptx1Gj
	 4c2xyirSPREXAu4kUZSM68mJmPNDGT4c3Np2CxwQKrqIOTZneEehVSVmRQfzHFiWkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
	b=Xlkh1/0B+Gn/1VnxV1xg/gogonptleTUpmDKajqei2R9T2R0wB1QZAMDqeQC/6iKn6Q2
	 97iSThCGSH+oObclLVrSppF0vizWsPOrpQrWYdKIbBIv6R/2RT6hqudKuVxlE5oaSIs3w
	 bvf7zKjwKcUJThRJt/YB8JhA46PLX7Fcn/FbYCm0jTj4mlmcFdKsLWkS1DXQg0xBhNwhm
	 QIw05DzMEuDMoIKgWbO79DzezCPnnnxCfWK1P8RyU9tPJSQAsBcm8PMQeRkDZXCbBTdVZ
	 x3lWakyxc6W229tOWTE7jPqiiYWVXucyzunnSMZwTPK5BLnnbzqK5Wf299hcj3N5yDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE704606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE704606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso104774f8f.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322871; x=1796927671; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=YmZwHQKDEF5S5jG8Yq66sctF1XYtPgdRoFg5rldTQrYpC6OPXAddnIAAsvEkOs9K/L
         X+JBH6zS0jgdTGQ2LR7NCoV04CQbDuTTaP+asrhryq7bbESCerR+1+ZDRPpQO/4EyYBq
         CE46HDqFiF+IjJTdYIxxa5rgnv/81STPv8zHBs2cy9bzxNekk1fUQmDqVPtrnsFnGbvi
         5fChx4YIYtxRpZ8VKAQLnFoEj6BlRiL5I82vLS/CMAE9wGJpHbZ4JoJMUkCd8/snk/Uz
         dduL1JuyfSP5JtJglr4lawHj5KgIHBZI9b5PumFCzR122Na88BYm1I7s+aYLfggC1fV6
         02hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322871; x=1796927671;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=uUs+MvsaKsbJEmpNt3opiwLIuww/pR4gTCIH6DPWqu1+0Zo7D8wwsNvSAMhJHe/jGO
         /uw0dHIqjBSkNnT/eTKULFlIcGuVm1zUjl27ZRQuksEQcvbdlf9CEW8wX0PaOQo42FWt
         NckWvkX+Q84c6ch9+R8kNJrY2UUXV3sOT++AWZxc7F826zqWF2wb5veB/5JApBTXJXD9
         biQ02KYE21aKQoPAaVDMcgy+PQuppCodJCSpGBBMJONjlLx/Cr/Z4W4MbdThN4xA8aox
         qBdtGXEcVPrX6ZbXaeSC7BCIi2drKNHO/fPS0MjxP95kaUqVcUoSAujCRQ2H98IKqKdV
         eUgA==
X-Forwarded-Encrypted: i=1; AL+hErEiXH1/eeP+wNvkO20N8VHI8/jvgjfQTxCHsF0g0H+8UPS6oKO/qh9IOil94+pB0F8FCvOK2iocI4aO@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUvUMzZmB18xLt4WO77IwWEGYlsxzMk/huOwpLwR5EBWw+2hU
	qobewUe85R9LOHnLw3yPk6qPI688aHmBxhJcVFSYhPUfgWBqmAA3+Sb4bTrQLxZq2VwPIOURQeP
	cTw3T
X-Gm-Gg: AZFdTZfMFq1nP6ooFVxt45Rual9BsgTAUwLlFIk8s0K8B/nTTF0vf0LU0dm8ioXuqgC
	dQajkXJXjOLyVZOLRMxZ/qMhXOtE5hqRsW5NpTI2mViLnszvxvmbG+rjlDSd5IjCp/r2EkfVLXx
	NSiUi7ro8sfC+eYKzbN9uCr/y8nqdLbO7TX0oIPF8f3aQKmt6kd7/fD99QzKue3P26eHqectbPl
	uiNEi9JaRTDiOMtMirZu7yAeTtVCk2rvo92Qrsj5k/M7az8F5mFid3JdDXs+O6wM+iUGRW8hJG4
	H2F3WIt/Xrs6bk+VfBNk07IXdmZBLpSgkhqLS8P5ky5CkTQDrsWAr+Z731YjqwBvtIFquaztN3N
	MeH4aEAF3wQ/yQdg6rKYv46eM0L0yxkRo8NN5OG/shty1zedU1Y+hgPrTOfp2XAGsUH6q+26eHp
	ra1uqSAiGA3w2z5uvPWJpqJY8ipKySYNhg2BQLdQuSqXwnOZoF5NBWc1uhJukQoO6wzNGs25GxX
	9UlOFyk6aY3hLGFVMKtvF7HMjp4jJ8QU+pfuOLyZiGLT9+hi9TbAbj456J+4sTqmO/yTDIhFQxc
	pMkt1uTQlZWCG3+8oiyyWpq7kDSms5C9xe8rD61lBol6IBrt
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr103454145e9.22.1796322871383;
        Thu, 03 Dec 2026 10:34:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm676999f8f.26.2026.12.03.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:34:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by
 firmware enabled
From: Jerome Brunet <jbrunet@baylibre.com>
To: Yao Zi <me@ziyao.cc>
Cc: Icenowy Zheng <uwu@icenowy.me>, Rob Herring <robh@kernel.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axGvtPcYNBXVHOtK@pie>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <axGvtPcYNBXVHOtK@pie>
Date: Thu, 03 Dec 2026 19:34:29 +0100
Message-Id: <179632286978.3916230.15353016991874586858.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3947; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4PqDGtDyz51Q52Em1hmSQGOoHnT77iE21pD/L00Pbbo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC20zz4iaz/+tcaOvSFR3fedtKe2tpk1Vs9Izkqdz7f
 j8SND/RUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIk8mcrwP7jg/dWbCZeiHbV/
 u/ct31bX/OYop2T22Z9vmPx8cwy+MzEyXBfUt4zczXaQJXaBtvzOR0VHKj1/Z9dOdHP/v4qnP+0
 yMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 18:06 +0000, Yao Zi wrote:
> On Thu, Dec 03, 2026 at 12:29:33AM +0800, Icenowy Zheng wrote:
> > 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > > 
> > > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > > and keep them enabled.
> > > > > 
> > > > > qcom, the only current user of protected-clocks, does not register such
> > > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > > welcome.
> > > > > 
> > > > > Tested on Milk-V Pioneer.
> > > > > 
> > > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > > ---
> > > > > Changes in v2:
> > > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > > >   (Krzysztof)
> > > > 
> > > > Hey Krzysztof,
> > > > 
> > > > Using protected-clocks in the way proposed in this series would give it a different
> > > > behavior/meaning compared to what introduced it in Qcom:
> > > > 
> > > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > > >   reference won’t turn off the hardware gate.
> > > > 
> > > > Having different meaning for the same property is not ideal, is it ?
> > > > Eventually that might be something we could fold into the framework, but that can only
> > > > happen if the meaning is consistent.
> > 
> > Well in fact the purpose isn't the same on QCOM and SG2042 here:
> > 
> > - On Qualcomm platforms, all resources specified as "protected" in DT is
> > really protected by the TEE. If Linux even dare to touch these resources,
> > the TEE will consider this as tamper of TEE security and hang the system,
> > so these resources should never be touched by Linux.
> > - On SG2042, there's no security enforcement on these resources, and Linux
> > has the permission to access them. However this will render some part of
> > the EFI runtime service unavailable, so for the sake of EFI runtime service
> > availability these resources need to be kept on by Linux.
> > 
> > These two behaviors are not possible to be unified, although the latter
> > isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> > 
> > Maybe a new name (instead of protected-*) could be chosen for the latter
> > behavior. Considering it would behaves like the `assigned-clock*` family
> > when in the clock framework, maybe something like `assigned-clock-on = <0>
> > /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> > */;` ?
> 
> If we are introducing a property to protect clocks used by firmware,
> it should probably protect all its states from changing, e.g., rate.
> 
> The firmware might expect a specific rate for the clock, and if its rate
> is changed by requests to sibling clocks sharing the same parent, the
> firmware wouldn't be able to restore the expected state without racing
> with the kernel.
> 
> assigned-clock-rates/parents aren't a solution here, since they're only
> initial settings and not exclusive.

Maybe something on the same model as gpio-hog ? the use-case looks very similar.

-- 
Jerome

