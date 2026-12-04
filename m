Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358206;
	b=dYjuSyj1HL0gohy8X2t7KuxToiwlFrR7NCvlbPEh9berSH7cOYI7HkVmskzMG8LSX+E2
	 SscGzJlWtJW7KZK26FKl/5JLUcZNGDt9Zvp9VwyE2dfNnLvm4eqhxsbCRF9U/cpCEQQ3p
	 TxDYfIKsgn0hedanaMSlidF8e8id7a+knsbEDutX1P98MdGcQbxbn65AHYZl3GvxcpmYF
	 g41yftYV3oDGx7pJ5e3p7ivlgvRgjD/xRNH9yzC9fDycaAbwW8k4tqz8Ui6KDWxaFNyRg
	 K3gasHsxqZblyoMjKNYbRjKdcMgC/1J/unNvbHlNnBdrMk/EF6RZ0jGhpxRfX1eM7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358206;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Message-Id:References:To:
	 In-Reply-To:Received:Content-Type:Subject:Date:X-Lms-Return-Path:
	 Content-Transfer-Encoding:X-Original-From:Mime-Version:X-Mailer;
	bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
	b=CEVCLCqqNlFloPdI/QmwbGPRl9STbGfh7J+mAvM7/64qMremmvu7+bgHVZOkXDprGC57
	 evWKlduGBktkYrlpCStiRltUXc+9cM+txUsGClz8t14m8kizkH8wTKBiGXMegsdJuuofs
	 lriUxo3Y4MbWLUo1FaibxSWZA+P5wuZO1POYqje3A8a9Dx4pIWob/0oS/dMq2fmJyyzc8
	 4aoMFRX3vzKnUxBcmWGTXO7ib0jiWDNfnrNzU6J6ifjjqA3SbtjWea5bkM4V3L1WR6zUa
	 WTvLTbKp8z1z21Vzzq3J1zxxhRvOO8pamOib9ULzT+nuQbdlObcqedoG/dR4gKRmplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3B9606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358199;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
 b=oBSHfCPtXoUbNeP75pdPf1sMqnIK9swuE1hCsGb6LWacPqF897pvcwusB269xwwbqdePHF
 CB4IS9PGvsnaXoHVoPmZ+aioiLDufI1dYnm2CeQ2QM7lHYLh8qCEBU8f7O7xAKsX/IWFHW
 owfsPBzHt0S8zJohJZFBOn6a8RD8w1s2CbeUWhRVnOpy7sfI+vZdLHvdWlgVyDN2GY4VVT
 SskSZlfdw3bFTSfD/8fOXknfBt0pJGgSsTbX4hbe5kpPaSO2YubNdSqAE1wtYJdyr8+hAR
 YnB3gh+1O6mk5+tkSAatoGdARKYr4W91Umy4YicX+I1TwTvUBBzz2dV70HnqFA==
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Message-Id: <20261204042310.2985518-1-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-6-yang.wang@deepcomputing.io>  <awlv4wDjNQ8nXYiH@google.com>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
In-Reply-To: <awlv4wDjNQ8nXYiH@google.com>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:17 +0800
Content-Type: text/plain; charset=UTF-8
Subject: Re: [PATCH 5/9] platform/chrome: Add SpacemiT K3 eSPI EC transport
Date: Fri,  4 Dec 2026 12:23:10 +0800
X-Lms-Return-Path: <lba+26b124036+9d6c28+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0

Hi Tzung-Bi,



Thank you for suggesting that LPC and K3 share their protocol helpers.

In v2 they share response polling, protocol v2/v3 transfers and

readmem. The EC core requests the IRQ for both transports. Existing

transports keep their low-level default, and K3 uses the rising edge

from the board DT.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
