Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216871;
	b=POQZhfcfwXTKW1f4VmiqWed+YflbWhtYjzDk8FBn5XY95ktQhulM1Xrq86SE/pJ1cpwa
	 AdCdQgOeit+QFutN+XaZUqtFKhpTZSONT/BmPcfOFyeVGPenrUiU0LnaLm51I4XRY6P3Z
	 G77tQQs2s2LESCLq0xOLw+WoxpHKlD4el1BkN9kvlD8gOSAx9J+YVRe0vwX/Vdf3G8iHi
	 xQPF4sXVqlQ5pILQpM54DDkjslbsl1I3B7gNFkauHIEDdp1BI0MWkap99ZL4p8VDs/ZBa
	 ETaPg/iwvaw2LTlXSIsoqC1vA4iuev9XrCXRApCLUgi+rNitPohrl+75HZu9OZuhxkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
	b=Rc04taTAZT7hAlCl9k/CiLmMEz1DgDBLcCN70emxDJOJYqYIevv5X5aYhGXJMLHg3s80
	 HWgS72UPTyLxYrN0Ci00Poqo/koBM1TfurSuiQf3UIl7BmGzizjZ3ZgdArzV/4sz2rM6j
	 T7aHtCfuXULmswSG/eoPB2K+jWQKXerRGaNuHh+1/5uOlA9v/yqkrE2W/jrAE29b+L0GY
	 he8a3polzCLcET7zvSj0emCJML+bfXC9JydwMIIjFs80+2A4wZp3uTl5+BcuJYoRydT+w
	 4XhhgxddhFo5hqXLUXFL3qceqQIZTUal70hD4dlx7nJLynstLXg3MQL3P0e78DtaHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpTVmNDl;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB6E606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB6E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpTVmNDl
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so81369735ad.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216870; x=1796821670; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=cpTVmNDlVgQKilnOjYDZrj1lDE4a8wYgVT1gd/enWN/jpYvczMiUmn/QY2nAR+WTaJ
         1RDwHbAr8zY25k/FV6NNF43Ny16kdg/D6pCMpet/WKm9nAxbh1NTFcr1EpdD9kbQatnR
         jT0SIHKL95eK3FasEdXrc9erq4Z46YxD+/nIuMJK++E7feGWsTw58bHlrRWGMtGqP2Gg
         K8iSZv7xFb3c4i7n2XOrkvBoU1AD+SSh3HxMHTWbfRdIh7jQQf/GaTTesmBjioqwP33k
         SmjYOEEHRG4UK7XL00m1mUYAkQw20EiB95PuLSVGiJ4jKacH8uaPXS0k091sgTlne8G9
         gTlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216870; x=1796821670;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=pHpxGwqbCyi09czRqkFuJ8fUrXUQzP21QsyuwdLOZ8bcHYEmeZO1XcOKPzgVUHIBl6
         DPjl1IPcuyekQzzV6kHWciEaVuW5xhHKjM58+uI057/KzdJRbWpAxmkCuHa1j227/cws
         1zoUrisaKWmafjfrGEHjoh5aXFZEeLtq75UFF5ZVGn/AzdgmabAZ6VC9hToL0gwIY8WS
         zlaufKtnbBvjVL90sjT4sLOP+G8uzT4NOCRW0X5G/sk/pFwFF4OF0RJt8c+hMhgIzZ1Z
         P00+3jsgQm4S1kQ/CQidz1n9t+VJseH96psSCYv0N6q1Ko36Ks6XF1ImUD0+vYM67rC+
         7w7A==
X-Forwarded-Encrypted: i=1; AL+hErEnPhfBwHUSV7nPmtE5fD3yX9seeXXRupAPWE5K1JGJ+KHoKhNWNo0VMxk2+vWWGMK6sNd7c96Oah7k@vger.kernel.org
X-Gm-Message-State: APuU4Z8eR1GolrEXaP37aM0XNGQQcgS+HtTqCi6mk188fh4W7Bo0vX9d
	dP0IUgKdWSCdEizUQV0YSyHWfzUX+Xw3DB2yBkR6By34tzgOCu95u+LLqaWPT75WfGAEqDH8
X-Gm-Gg: AZFdTZdKLNf2G6P9t6NbMawOb2/oHpxrNHW87e/fPylcCGl8ZKXseHIya5GmsOEPuLa
	BuQVXthSetzaybnmQClYGYMuXY9MFGz7VCBu0Ng2Nc0W32ZWkCkOkPuhXNsvSa43qpi+fZK17dw
	BsMSq34PwPVwSDztrAUL0dlP4EZuaIZfgGv5tKWgXyHZPNJXEczlCD6m+CkEX6jiQiirxbs0tro
	w0yz78Sm4jfPcXAx13QfHVyAK4YHIAHlFH3wKG8N8zxTcCsXieuInT22T0Q0KkiwWLqvo9IP4os
	Id2ZhOcXXEZNe2ho1GmFgxPZKhIaNkv6S/+60U0F6GV61hActLB8hT/loZ0Si24uPip5R1hBhQ9
	5ycdM/oQbI56h4gmFa2h44omZxUqgGWSjnmnmaDU4WcaDDtgppgBVDbaty2XWOlicF3E/a/jybD
	1HK2aNWUu8A4rRxXilX1te/hIjhbcNYbGN11yJ4Mi0onB/9TQBx4CG9TG3NADVGIfyS6vye+phV
	81XCKDHgdp/enu6/y//lrwlIWpIYyCOAy2Z3SGNwPxiq8FvK/9URAD+SfYSP44s04OwDpT9oc/9
	efKnimwvhMuYYh9vKmO9xaQOuWBDpKl7CGpj
X-Received: by 2002:a17:90b:4e8f:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b41c959e46mr45557107a91.45.1796216870562;
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5a17a9bd1sm9206671a91.9.2026.12.02.05.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:44 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
Message-ID: <e4456300-9128-4a34-b951-e3991f598937@gmail.com>
In-Reply-To: <sashiko-outbox-239591@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
 <sashiko-outbox-239591@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:38:02 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but DT binding schemas and example nodes place clocks
> and clock-names before interrupts, following the canonical property order
> (compatible, reg, clocks, clock-names, interrupts). Could interrupts be
> moved after clock-names in properties, required, and the example node?

Won't fix: as on patch 1, there is no such canonical order.

Cody
