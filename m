Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225405;
	b=T1eiqhJj7j4qnOrG8NSAGyk6F8xNQnimpguDo08bBUJb/QV2cmt8BIe2YSNaW/C34rFF
	 1xfkMsFaDOf+15asRTt58VXbhJscvQTVbEILqcNYNYmrKU80xz8xPARDoPfcAodmwCNy2
	 Ed2cSb2byJUYPhgGhcMKccVHKrydwhBu7CrWYma2fhOz6j3ujxoBCVl42lhz9RRjpA0EK
	 hEW+UzBEqBTbD/inBxSo56+Pxnjt6366f4dKEV+hFwtA1ex/hBoqdXWtGTzaca7ZtX31M
	 xIRFByPkIAqfBL0nzCfwymu9iO332M+j+WJULIJxdeGCN1orblP3wTlde3AkAznDzaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
	b=KpGDL0MvlLdO66p7og2+zpeHyGlQnEFGPbmGoHRXuTFgoR8ldXD6VjSu4sN8WtZ+NJGi
	 uB+/988LLllBPbRdTHR7V6ODevfLDz/bVIFXZMJNfPFlT2bed5npjqNuQl78sEKEmJegu
	 NCluLNLQjyJfQFPFpWrsweDVuiXIvfMtAQR6GVIYcTDjlH+R3FjLoOa7dVdPb48Xj+vD3
	 Y7XODg+T0F7wS2thRxV0e1PqfsAwfzpzdyn6R1GnL+58Ciw0XS/8Jx90haAoY3DXoweky
	 HyhW/dLre2tpYvUhZvhbhp59iok8JHJMvanxuYxuXSrzXX18pMEpI7nArtN3IfTf9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j9rtHTfS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A35606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 19:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j9rtHTfS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso28306195e9.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 11:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225403; x=1798830203; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=j9rtHTfSrE6QZ7df2IDzqpKQrMESxI0gV+dyC5J05Atd47aSZxhIiNLWCh8L7BB8VI
         O+5HKRcTJNeJU65T4s71bgSKpTrt4Xm48iCQmRlpefGQ2qq3aXyn3eKOerl3ar2gK1Tm
         IOar7XAecPeR+cL5nt3Pj5s0zspXq01h1R6Sc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225403; x=1798830203;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=rFkpG+zfwXiZ9TTRd/agcJZixXyYUWQV+QyuDOmCMS/sjJA0zBXnsgKPn28csIYimX
         F63hSfyqBd71N2Oz2LxAC35UxvUnvoUgq3LTHbsE//unkTXqafMsPy6SHXLi5f+GOC0I
         t83wQ0di+suzoA3FOldsdC34SanFUjicL1ZPJkU6xsSimWb8S/hYTuisrPyfbkMBtlgW
         T+qjzNH0szLiKRbm/b6n2lQPOwEhz/UXUpCflrJhNkqHAqurE1w/jIVMoYulJKPPdV31
         Oc+k8Q6BOY1uqdh4ZJo4SbfhXwJMLvT3HMFUkAqbrVo/yOrsOh0HiZwECVf94TPA4B3F
         A4Uw==
X-Forwarded-Encrypted: i=1; AL+hErFuQc3CTE4ZC4T8GA+Q8Bs2fgLFoEWIVtWpG5sg4lJKVII1zz4tN58Gwlq9MLDV7TW+vsyikLY4oIeO@vger.kernel.org
X-Gm-Message-State: AB4q+uH6geO/pkuciNUZXic30weRCJ2CT7PJVYVdZ1fiPrpC/HKNJwg2
	MVXS+gzWv600Q8RZX/mUVeVNEfh90Y4dUintJIZ8C7rZO4M82vTsSkedMi9/9TaqyBU=
X-Gm-Gg: AZFdTZeZuxBr+KTa0v8RtlPAxO6tW2KLevt0UE9a8luD7xH/9bTRxAC2EochGirdGQH
	3Z2CMy8Oq/wum/rAo364N3ehmT+sq2RWAwvvQArvREdub2o8ZQ6m+ApMYo6J5roL1NKINJ6w+we
	p30ec4WD2oHc0wDkAjIhDaZecm4fFwJjxueAg69lKJoks2aFe4I3izAVt6yXqnC9uRFiFa1J4Ca
	KjTKk2XAcsONt7qneZL4zz8nIm6iAzTHzrF2KMD33itXYYQfKav1XzFNq8WntWKp4blvQ3EK5QM
	n2W9KGocqESVy3DIRE8luhqAIfGYM9rdwXKfhjMcqlGMkMz9Z4fwe9rv3DIV22uKf4ImNigfNKk
	+C+cmutbSD8JSTGeKlxgHcXtNMkgildmtV64hXyUohNbki2aOdVEvQeHa6BFehpd7ZYAe9VA+Yu
	AzKU+fL7glx5eqAiCECL6PtsTpbh68EWA1Yg9gQVVvrk5lNMbBS5fO+puf2ecFdefoPyb+nzWSp
	Gtai1AMpPuCKInSMKcDqN1rmpU2b9gtQ6Ig8c3hWbZ8s3UHO47UGUN7XMfnaMHGOr74JDnI/5qM
	JUm7o/abXmr2fWMZ/8FRXsn/jqhiJjcUiNL6sy3AtAC2KjkFl2s9UhqS5jWKM79BzPoIxojAf53
	fEdH2II54UfXyKzI+ircGOjI3mNE2CW82qTx71PXS6+U8B1egOTOajlDgSnHHvxI3ZHrB4eVzjg
	Et0LVSekyhWle+ddWRMRKHhP5ekR4hcwJPoiU4Bujvt/DPgE9ZaAedt4CzZ9pec/1i4gOJCUFz/
	94g1eSmQbrEihVdm4Ifw0A2dN7ffQ==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr210514515e9.18.1798225403105;
        Fri, 25 Dec 2026 11:03:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40610549f8f.58.2026.12.25.11.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:03:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:03:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
	devicetree@vger.kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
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
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Thanks, these look good. I reproduced each of these and have verified that
this series fixes them.

As an aside, this isn't necessarily something for this series to fix, but
stale properties can also get in through kexec_load() as far as I can tell
since userspace supplies the device tree there.

On arm after kexec -s in my tests doing kexec -c from the second kernel
ends up passing both properties on, and the third kernel then oopses in
__kho_radix_walk_tree() during early boot.

By comparison it booted fine when I removed the two properties from the DTB
first, so maybe that's something to think about as a followup.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
