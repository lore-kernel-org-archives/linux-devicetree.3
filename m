Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520988;
	b=rjAui+rKJyzwNsDVATkPRhPhQ+qmgrvi3m1v6+Lk3df5Om4NJbRVprpuwZx/noLmXsRV
	 Ex1svjzDRRuKpY+gs3jD52BJL4WCa97o50h9NQZD0h38km34w7kT55MDwJQpvkhN/z/SJ
	 Gn4KTugViM0XUxh04luWM2m1Gv8KT+JORVIPmA45zy7ljI6jcEZqGu7Tv82K6fPTo0KH8
	 5bqhqw9PkXujGjWP5bKhjJjnjLJHdZb0t6lMgh07hvr+6qnisZbpSjSISb0vRoj6RLWx6
	 hgLAoQAa6IJdFuzeoKY97BIeaMQX9oAjGT17FZmTdVwwZXfJ/1/D5iC10+M/QF/vbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
	b=dQmsAizXG2LX+QDfUNyQ3EoB2E5wIZw7jyUeIrynHz/D4pW3YNLbU4QD3dsuC/4ZVI5Q
	 IhEDwYm5WWxa9Rj3A3MCQHgx3FIj3CTSlCX/3f2PLdoYr3d3q0FHY4ho56DBRjpXNJHJe
	 7GriXWM/CJMawQXi0g6fvo6B52dDBjoU1lTDk/YTWDz+rSL3kmAY7HqFsRMnBvxDzJLbB
	 xLruSx4Cm3hMYLQSw1vdfyEtvHUNsdFAMwbdsEQqwmuyJv9gqsajM2i23Q3TuTsHW+Q5C
	 CQPjI/QRS32lyE2WaCJ+axKG6f5n86tcezNeCjE635Sb/Yk4v5nGYMJWlaZYG5nwumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7D9606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7D9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f3f8e00920so4539575ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797520987; x=1798125787; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=c3vW8HSUoyo22cZLv7UfX2BQIxui3ju2nT7xb6WuyKYX3/wgFfSKh4IdQPIGS+5VGp
         YuhntnWXhn9mzSz0w/O5cY0oTVboxMTl/tPMXT2K6guf9HjwO11OGGsdN/T4JCMRtwuH
         WViIZoqjPRskELd7A2l3zuAbTpE9nxgcXRhNKpHI5hexZ3WkFk/4RLjJvg7d0YDMriMr
         F14RMvj6JjGkdkv8gzlWvbnlMalL7DVlEKY6OdTpHCbVfeTr36kYs4dr2e6RUELXrt6D
         NVHbHytm7aEvcMsJMV7HTPL8x7rgIsufgkgSHScqJ5o0RQ2xhfimDDkmWTIuvXIPko38
         fS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520987; x=1798125787;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=BGkVhO4iRsyxira7KVpPloa3zQZnXfpc8w0UZqncaIwf7NOqdq/nLSQhxddnx+9Apy
         YzmULyFGIeCDvn4WLYhMEaI2izxJ65NcOWxFMO9BVFIrD5TBollG3ozNZ18Vv9NH9lar
         ieQAw7mOhN95oyo55I1lUocvflvgXlf8HYgrFfLVugSdhyJkQ6du39CeM0PAKkYhUBtg
         tEbVPNueHQlmNTttkA4rGwttguHhuvUPFBXaCrcsF6g3waJSqMniXlDUF3mvLn4QMC6m
         E1SE24teI2+eGxwpAhkvfDPA2jVEwPl3NNpvicSN4hVc+NbPTGrKyzJMbkRgiq8RF49d
         GEXg==
X-Gm-Message-State: AB4q+uEJqRpnsDPMa2HdYI/Tr5oyjb2491Bbmm53SAmB8RLkIb/ZiYmP
	Zy0YV0O/EilXg2jQCKNtGRg87IM7v+TeXWyyxnxlZX1DyHlE7dhHYDS836+nHy2FTSWkXBCaWHT
	IOK60
X-Gm-Gg: AZFdTZe2xb5AITuNDlxFHQfdarkVmy2hn6zVeTlPPH/kL9SNS3hVMZIo27mKct0oU8Z
	CXF0Kv4HRjVMD9oQZsHDBijUSmLiUMTpFSitsEIOVdU13i6dF/hiBw3KJsgG48qs1+UeRjDsW2L
	tKDpu00Fl9EsPAofp0C7G98i28QR1bwb0aJBuZC354EqOLz//ZugpEuXgPfvbXkNNL/5gZ1aWNb
	NvsFkZn8t2uwtChLzVj4put50MXZbPpiyOv4ecU+3F6SFsL2ma/ffnemhusFsh6nHXOxM+Mkx2R
	m4MQxbGejbfl9xO8rutUrfv1wQSMd193kZ6ID50GnryspDZZC+niGgUXOlkLPSJdgT1KlVrpvMP
	LByQpKAdS1hpR00U7CNQPWUUnfKu8DC6nzBsxcdRJnrM+noR7kKaaRULFCC9Pie/cO/NaWwbr+b
	fOSy8FmK+jLeaX3B/CMmnxhXK8yxU0s2BqAQGX5aEIpOhE/sdERwbwDUH1dkDMIPr+0KRL9jmIO
	IxmxCiv6Z+QJlPH6laGV75tzsChcKPR5txDOTYN0nbCFJJ4Fiy/U3X0W6/N73NmLlpe9kunZmg+
	FH6O9vPwBwBWyeM4vxlcAAn7TSEyDkIf7HUOnRJCnZivcSK1HRE4Hg==
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr15226795ad.35.1797520987463;
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm85498905ad.31.2026.12.17.07.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:05 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Hari Nagalla <hnagalla@ti.com>
Cc: devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andersson@kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x
 Single-CPU mode requirements
Message-ID: <ayP-WXG7yxqJPwUo@p14s>
References: <20261207091133.2114692-1-hnagalla@ti.com>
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
In-Reply-To: <20261207091133.2114692-1-hnagalla@ti.com>

On Mon, Dec 07, 2026 at 03:11:33AM -0600, Hari Nagalla wrote:
> Improve documentation clarity for the mboxes and memory-region properties
> by explicitly mentioning AM64x Single-CPU mode in R5F Core0 configuration.
> 
> The updated comment specifies that these properties are mandatory for R5F
> Core0 in LockStep, Split, and Single-CPU modes, while for R5F Core1 they
> are only mandatory in Split mode and unused in LockStep and single-CPU modes.
> 
> Signed-off-by: Hari Nagalla <hnagalla@ti.com>
> ---
>  .../devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml    | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Applied.

Thanks,
Mathieu

> 
> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> index 14e6b2f817b3..49012e50ab2c 100644
> --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> @@ -140,9 +140,10 @@ patternProperties:
>            Should contain the name of the default firmware image
>            file located on the firmware search path
>  
> -# The following properties are mandatory for R5F Core0 in both LockStep and Split
> -# modes, and are mandatory for R5F Core1 _only_ in Split mode. They are unused for
> -# R5F Core1 in LockStep mode:
> +# The mboxes and memory-region properties are mandatory for R5F Core0 in LockStep,
> +# Split, and Single-CPU modes. The mboxes and memory-region properties are mandatory
> +# for R5F Core1 _only_ in Split mode. They are unused for R5F Core1 in LockStep and
> +# single-CPU mode.
>  
>        mboxes:
>          description: |
> -- 
> 2.34.1
> 
