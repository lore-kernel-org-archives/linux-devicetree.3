Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924999;
	b=s20NlZfBeT0BV7TbyU/2o5NMdxMWzb9X7jCGiPJ6pTmGeF3S8YYn6AivQ23UN0uNwMLo
	 3B7XHKdDYaxqv4InIHERoMbsQ9tTQZDjryomeVFLzvdmgtT8GthhjYzIvQdiw5DNsBEjN
	 bKf6d0L45K7JmKZ0JuZSoAItSe01q4b+PizqmdQb4fRtWs72eZFsN1sFkJ72oeFCTYVfc
	 GgEm9WBjKhcqYabLKQJVq9u1b1TVto6++ys8zqwI9w9s+YHAOy3Pu0M5PT5I43MmPDNqZ
	 HHyOtsXoly6EE7BQNUI6F2iWagVPUsakTBbQW8fYSBNUjvHKhVhd+EAZzyMO13h1qAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
	b=YL6Pj1DViHzputXvSwyKXVZ5f+54meEC7JpglPCB9GUsK3eW3w7kmnVB1GXvKA6X5D0p
	 T7pE2QNG6DdSHkA7IpKrjF5otm4lBPydaz72yCby2LaVUCv63METp1ZiM8rutqIYk7WQW
	 DdcgKh2N7FKxeWldvCfDZDgtvm9knR5PlRf25Ke0CbzTywNlB4MgUAPB1XAaM4g0oB8JQ
	 W98i5dJFoiNAcEbU1ttQJKliruHpzYj5oyID3Elo6CkpJGvL/behHh+3KFHkpFf+wTKvK
	 KvbQd1V/+w7zi4A5wjPuUITFuxPj33fEF6mi0WUlgZNSA+eG/BK2PkSo0a2vkUzzsQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5660606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 04:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5660606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4487541a91.3
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924998; x=1796529798; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=XblnL26gZ0x5sKmxmB22h4RsYVxJ3bhx9pMw0VoQaBQvAsA0TZqTfHHzW3QcBC+LJZ
         1TIFcXGCIYmwaTK8HLj101kNgw8cy1xRjiIluMQxJo0x26D66LNu8JtgKgQ8zCzK0H19
         VJdkLlh/TWrRgro7XvA0E+3Nm+DD5MVdw1Ml1jZtJPu39y3VUHvJTutzfFYdFj/WNgty
         rtFTcs52rJvMU2V8b3WAqVBoH4VT3gkIu5YvFiXkmIfT3f9spTl1VDQnuWBR2qdxjQp+
         y872ZKWROLzOg3hS4e4k96V9oJyLEsWuCCFGGRgtE8ggb3WLpWKADTkKY7rIBasA1pcv
         QMqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924998; x=1796529798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=nNZKHcyF2lnBdQ2y8kSJgmF72A6ofvW/DCzLe2LMCNRqWheYs7gOU5N1tkmCF5Oqwj
         5NsNCrtJEVLtPASjIqn02QUlxaoJmu8U20QNJP3jJEOJnvXVqU8RvTlemfK7J/Iltj8Y
         qo7dbJH8pqpHF6FOsZQ5bcRoFHjr0mvH7mv23DEEE/SLibkVSiwMhq+hAbHtz87NIBWd
         T5EuJRZCJcEV6DpXwX5/WEEUIx8oQCdsszHPWbmaiWlwxuHxQZDIPW/oSYaFcHsaU5xB
         raonqUjfeFrgYlFoaTbZCahJGyBWw4hqwCTkr3mTxSZT0zR9xIMvPcGyb/hp3mAmUZZI
         yb7Q==
X-Forwarded-Encrypted: i=1; AL+hErFN6CXMvpamj6KPy5bY6UDpZWsdOJEiPI5cYgcLMgwAj5Hak998c7pKXJjXKYeIXIceUf4wh1EwwYjq@vger.kernel.org
X-Gm-Message-State: APuU4Z/bPfMTM3rccC6eq3yOwC8WQPFSlu/EpziOV/KkLz9lCu0jpVXf
	h4j51ABQbWWu2IdiewTaKeGmLmekHHfb9SrsGcNEEnXnzsAsc7rw+ycv
X-Gm-Gg: AZFdTZcEKy67qunzJl5kCIdBE8c7ZSRUtnnSvACtlcxIpguWYB+m/qXuvM3rqSAopE3
	RaUbVxOJPz6lfTMcgXbyjzzsoeQU7AmwHZvOUH1NGWJNH1OWesY7jyyFdRmbibr1FxEU56MvS76
	qvTM46cpUu3ItAbqW2gXLY6tnflX9y38bpuEnkh1vUuDyr6RHKTyMNORtQFtxfNliCr52TcVb9v
	KTCZpMSj1KcAQB7VPzj1KHtcs+aVwQFAx8/aMsEIFl8eIoj6EzRb+QHLJkuufEYgOVyJu1Q1MEC
	0c7iKmEyplfT7jOhVOsl2ViyiqYipcMXBAjDnkOP1JN5hKON9/igURNdR2IG116n6jehERAn5aB
	d2uqbkTDg2Z8/qB9wFjvavP0JLSoUgflqsf2gQOWEB2h8VCrLNctEH6DyKJ5OXx8ubVCJFBBkbI
	xBQ91rKrL2f46m879wC0AkxNCJp3LglWUH8o/M1nPCMTWn4shQnAUXPn5wI/iDhDreZr6cpr8T7
	09GGGA1ti7SNd6umdHQP8eXtmGT0hFpEgbXLkYOe+XZvt5zgBO1+6gByvF9f0JNFNI7QJlDeMsB
	DUmTpsCNjtBiRzaSq13cmnHju8c=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr28700632a91.11.1795924998271;
        Sat, 28 Nov 2026 20:03:18 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm30085660a91.5.2026.11.28.20.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:03:17 -0800 (PST)
Date: Sun, 29 Nov 2026 12:03:06 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awujpqBwzap2_nF4@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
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
In-Reply-To: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..edaf3af49912 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,13 +18,15 @@ description:
>  
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - csky,c900-aclint-sswi
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
>        - items:
> 
> -- 
> 2.43.0
> 

Hi Guo, 

Since T-HEAD C900 is marked as deprecated, is it better to also mark the
compatible thead,c900-aclint-sswi as deprecated.

Regards,
Inochi

