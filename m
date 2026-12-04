Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358214;
	b=fUf6Ae9Z6PrK2KgcXpHcHomrdL4AVu9lyOtl6EQ1NE1kyOmgokAd9a+DFM2Y4nWcFWeW
	 NuujatMgA1chxwp7bu/9pZ5PpwNUze/jSA7ZIjqHpWKMEtZlf9qV2y1zeiI3kcdTV0mqL
	 S6ZbdZcLZB/uapKjicPuUd/o0f0xUrKaOylbrzmQI4IiCllhh7QgnyWMAh9Jb3k8ev4lH
	 sVQV9x7fW0wvqDugoeouCs5ML9Q2gQNAomTaFRm5IprXoFeMVVQ8a0rr9r1HRYNRY/jTj
	 OXoB+nUZluyw9uBcnDdfoZA0lGuPfBB2Hiplt3pbcRrU96bXwl1L+lkvgPqkcwlmEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358214;
	h=DMARC-Filter:DKIM-Signature:Date:X-Mailer:To:From:Subject:Message-Id:
	 X-Lms-Return-Path:Received:References:Cc:Mime-Version:X-Original-From:
	 Content-Type:Content-Transfer-Encoding:In-Reply-To;
	bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
	b=VetdHAsOqiCQaJpFl2jR/UMqVC6GPnuqKIM6CjHA6cAGV/mpHvzqrzmXBoMuKZRBum0L
	 wsxlu0jVaPoZMAvi9tHzPmon63qmlp3lgaIAee7+W5ZmTXVp1S656DPtCDPwNa4eDJwpo
	 4No/DY58X6EyL1JUmocxW0mpuzRwajShZ0vvoni1t2E11mtVTh2YEsSA82GbjcWzbc4OT
	 gjp3XuugcBgoqfOS3Z5A0TylV+HMksKHi7J4tjAjicl8OC3Q2FdPRyEO68jwZk0lUXG16
	 6bhzIP8rPUim9E1qtPyjZJ+aU4nsMTX3V2DNmWejm8ZNagp4kFu6ociGLTYLzImwIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L;
	arc=none smtp.remote-ip=209.127.231.28
Received: from va-2-28.ptr.blmpb.com (va-2-28.ptr.blmpb.com [209.127.231.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5194606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5194606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358209;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
 b=il2v845LpjUcDHkrJ0fRuXf+IPiNNSjT617KHxl9xcDp1OMU7K81Uy3UhtxA6FeOuCNQBo
 mxTav+ljfEA6VH+iiPYOG2d3ROS3FUVVLCmrJ2ReqvcDtGDuRqXdWCZkPThERgzKtQXgiq
 fSO4HX6Qu5YvUGRHpU5MC+lqObKnDJpCfKIxLeaslo/Xo0NiMkpT7RjO3lUpm55XfDhKvc
 EDsvxFmT6onEBBfnF0+ZKlO+L6rEgCey++/282enUiR1jPUbw7ba+wS8vSbxD2YCK93uhq
 dp0PbwGSwZFCR2DcHfq44/HTZV++ROA+1i4dC6h/KvW1hKRMzwCAS6ALdEo1YQ==
Date: Fri,  4 Dec 2026 12:23:18 +0800
X-Mailer: git-send-email 2.43.0
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: Re: [PATCH 2/9] dt-bindings: embedded-controller: Add SpacemiT K3 EC window
Message-Id: <20261204042318.2985551-1-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b12403f+5fbd50+vger.kernel.org+yang.wang@deepcomputing.io>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:26 +0800
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-3-yang.wang@deepcomputing.io>  <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>

Hi Troy,



Thank you for catching the binding order and for asking about

savedefconfig. In v2, patch 5 adds the EC binding before patch 6

references it from the controller binding. I also used savedefconfig to

order the five entries in patch 13 and checked that the resulting

.config was byte-identical.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
