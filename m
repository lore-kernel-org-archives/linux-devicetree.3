Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923474;
	b=NL3CchmGEnetplTeT2skHHIKQTXqFtrn/91XFwcvjlt8dtcWoJqiflKQN5r0HfNLg/Sy
	 h9hQ5J1fvNq1NdYmTa0HLtkhLHaIJlvpKEELosxSTHsjG3oVcwdaBePrL82QsdAYpWQvX
	 UMsbjfchgG57NWlzwaT05MdodNnzdhNj90IEhMlL7Rc5IdR1yqJIhKO2wn7OAKdLpdUiN
	 olhBz2Z2975HP3hXNk/WbFw1gEOEm3mig6g4kt/CxE3aFKnYciwvgeeeDYSy13Kw31j86
	 aO5KzgXjdIGj+LqBv0joPsTGESzNJPY+OBGwQiVpyjq6NhaOBmLMBhMWdQLoJeImfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
	b=bih1eWZFzLU05LICTq9/rvW24qsPGnuwJLY5/ZE5ndoc6iSOnu5OLDf/+xkZJHCBMR8m
	 Uz2iLUhLRRq2d4SfZHR1aUAZwhImqoiq3Nn83hHqCscnS/XKHpCZo+qu+46ioZxeNsCV/
	 FfLvg4y5ev4sZ/6moUCFA2VCofvapTc6gldTOCNnhnYcynAnge8N7RYOVwhiY8+FX5Y9l
	 ZOCC5YTEnuS8/5rt8x2a4zGmHzaSQV/rDksF2yPhYFVl6f0+VB/JpNd4svMJVwtflYevY
	 dPkn47u3PNWpjPYkc0Z0NAY5gwd8H+obHvr9Am43PTc881OQFxm3EYq30twIKwLqILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHw30oYY;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F24606A680
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F24606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHw30oYY
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so703368c88.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 23:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=jHw30oYYxKGhtVx7Jt5ByXCx50+MXuSkS6Qjx4+IbAfiElupMcqKOzeXOgZsYQ8mFN
         3l+Oe0G7AJkyt891ywUR97VvxQmrxom7YX4U6v6p30OZR6kSWt9iMFalhKc0VT/PpTIb
         x17+u2+vfTBUaBLBGyuOT0XHvsFbkpR3lfkWrSR1M/ItxfYasi1LKOecn10AOGI8S4Oe
         qGj3MbJ3DY9IAhlMU3EGONjyR59kXx2cb9RdOmMgxx0oVHQ2mAvgxW7uaJyEVrzYKJwH
         q5NsePw8eBLAlWdigRx9u+8icpF+1Cix1ugyOG/iuOgkLpayFirEDlgtkazvkeKqZ8SO
         q4HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=K+thztNaXVgQACVq+VLSJpRXicuiUQb00fsC5xOgNXdZ9gqkdDCOaWc/hOZ0cRb9kD
         QJfoc/mq9l7oNFkPMFotVZS1lIe3VZzuDL+aOAyyqoafHf74xxYkxfVSGQWlO5O5US6X
         +um4L9oNZLQoP46zR5uxiaZQLme8cVHg6cWGCPU4LX0/4FtI0seb8fwm99nJ02pyVFOJ
         s7WWRq6q32AWW24UUC98wzKZLR4CXsvIbTTrKXPuhzyXGcIcYRssbC8bGUGOC/eSQIGY
         u7OOsWfyGKA3uaclYItHrzTLoHRqbrtFQeaeud3R2eOOpFTDk+Q7XrQZIf1Rqfx/mUyd
         C9Cg==
X-Forwarded-Encrypted: i=1; AL+hErE/VfomSM2MIfROe3UK9O1afqpDzrs+0xuaRg9/6QzDf1XkqSfPuxiBkAxmt9isD9TUJ3URUyjMMgIY@vger.kernel.org
X-Gm-Message-State: AB4q+uEU2C56l2Aaelvot1HAvlcV33GkF/mBI19mVjKRWxPuWM0za8K0
	JwFhM8NQOR6mQYxVO+ZXFAkQNSIhIF6NImC7BBaOoxzkdDZxDP1S5P26
X-Gm-Gg: AZFdTZeK6kE7brDetOKvnIKXCmQb6b3NhRKY+dt64/pAJmmHWE1kNzKuTG5iTR0Zw10
	MXEiemURVlmX545fc7ZuekvG0MrYzF270LuxkhPmxLCTL19qkywE5aPfkvSHbqRjAjVETtw9oyL
	AncsLha/Ptv/KgF61SjsDBXgbDi+jCYYt6//PlT34RXTe9rFoC1tiEGTj9yRPgwtkQ6Dr0VRXp9
	ySNnVSSkLM1fbOae0rN/p7ifRcoOF6GBrgCXuYLYZ3kSw3PY4Dao4c0zulYiED6E0OrQHWmHAOp
	IdrtJFNb0Yf9TopNzANKLCYK+04EGniB0C1HmFQgLEb8kAEx/5iW/bmIGLMKN9RWl66JH7cxwJB
	K47YF8Z8pD4aCn5ZAj5GEQACdYyyivRIu9sCN1ZXCMyGg5Y5Vj3U9WB+0cWLPmgpTERIVCL8Z4S
	2c6UbQLUcdQTkUPFU/x4RYpHif5eXfoWOn8p8DKY30AWMImfbwLqXWgdj5xepDF6oSmCh5aVuHi
	jrgPn12acWT1HzdD3x3lSYGpzPR8PWceSfE6DNGyoU8XF2m7HlnjvtBQbHpnmke56D+o5wUqjuv
	3K+SgKMwcqCMMau6cR2S4eiJmKqg5cUbUdS1qzaitWdy9TCq+bUtndK3TNFls9omDPmKmoikonQ
	W7jExcsoOUUCo+D1mblFP0mjhKkktlwQKAhGmXUN6jwQrdg6HVal1KrVdaTKVlFv9ctgRRAYB
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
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

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke
