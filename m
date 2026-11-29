Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795962331;
	b=Z0znRLQ8lm6BDGLs1Jdn9sNl9tlzA40BPQQDZrqbbBHWkvt3+272Xxc+pTh7spP+yC1E
	 3YBzEU16QDd8H3n+HswAdSwuD40/peiQtjpUuF4wMA3iJHSa6LVqQHC+bK3IkKyeYzgDG
	 H53edxX6QNeDNEC23X1hDISmXSbsDSeHaD8U1ACn1W1moeOn9qX+Dm/5GIMBvz680VJ9Z
	 EZhLw1rqgXfYm/I6UbLm2qa9ru6Us+jxYxwRoKlMj+7j453iIL6MIQf700X/Edhilizh7
	 FUxB0FEXCyy1i1lsV02j2PxEFSn/BdPnOmz0hP9bj12L/iQBG+zegieJ1YLaQaFugTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
	b=jRT0HSS8ViH6jBTPRu8xErEmcmzUW6/JjrYLlnww+6C3HVCvQgmPdyyo9+nx8e23tneA
	 v6jD6hzV1mDnsm1l4jH23UvfOrXeZ7uxjIT6EwEviLNpoRMOFSTuumk7c/Qyv26JaBKb2
	 uI0rv5cf0ZbH4nKepOK7NUihdHzZ3XvTn+Uvofh9UQp7CfO+1LNU8uWWMzSgFf6mulbKT
	 27cxyDmVeNpSSI1fQ65waR9BqIxP15xgh76e0QSL1gG4ULqt1qxKXXPyE1FdVTISRcx/3
	 x9YfDsivmU1f+xhC8Fh4dQDznZ24WDY1BWNpc7PBayg5d1PQAOCLkKu++llHT04YeKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Zhp3QL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB391606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB391606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Zhp3QL
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c35262674so70802081cf.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:25:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962330; cv=none;
        d=google.com; s=arc-20260327;
        b=RG07OTtMW59SXI+GPJ7s+3U9otkmG3gUiXdm5X5iQs4jwdca8JG/tBTd0aZUzsreop
         vVTG3xGrWzUSFPf/htKIwnF5zJBb4rzz3ndB/Zoxq43CjE2FWo7e/+/fp7OkuM7HBiHm
         SiU0GPmJVSAYxNg+t+GuzVU34uVgLZtzPaxw/MzfZSsdqxi+tG3ZKWeD8VJjVJJFExkL
         NZO9tXreOCup4/+qvp1/rvAFTCgBQsi5RJMSc6+lkTj3d3MFYx/38VcBfHO9xwLObVvY
         6jGh8Tx1J7awTR6/5BHkoNOBsJFUfHwkK62N26ewvz9AEZrrSg8lFYj1XtpvBxA/1Qxg
         qyvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        fh=MpL5tA4ideR8A+gAwdY50MgCP1RiBW4ezznmLRBqu+A=;
        b=I+eHbdDJTSnIzJHS7dFHHSyAKru6HlsOY4QyecW27jAaCswGPwUyEBTuR5VI7pe1n+
         fCj+heGcgsqAyYCCn0wcUnH9nLlWrNuCtiHsiSr0aTCHkX+R/xF1MWNM1OIXKL0dKwl2
         WSNKVJyIn06w1wDb+ZifKOX8G06lQztNI7QA5KjERPrYrm3iBhMbRb+S6LOc+OemXUmv
         QzfHgFheaiRbP0zuCatDEdxKzEykU+siiro4JmZb5tJ3LwgwOCOro9EAQCiuoP6+Lzlm
         1BjGb32oLA5O6sSDopihICecTz4uepkTLsTIsu5WSLbTUjagSPuu+J6bUtHzRJPGMFxv
         wEgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962330; x=1796567130; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        b=n3Zhp3QLQVk6l9lAAAO1IefdGJ5Krigz4mIPZrDC+R5kH08G9BCffV6Pg9jXdGKwrX
         oUVPyl+bWwX9rResQdlGsQpYpZ8s+gtk6/4uowjixxS4pdd/Eanv6fZYHkziSJ8p1uy3
         EmkNS3lHiYma9aW5p2EnjMH7H4ZrkJyqLYFUzdv88aZ9O0QrglzR5pQvchgQd8NpfJMd
         G4HkQnwXBnRCJYUgQ2eOXCoCgkny02zT54QF+oeVw0/z3hAydhgGqaNURINs8LKWtpvm
         2xPqMow9hs67RfMRnz2Me0cQEEpF8VwoyDP5ucC+UhfSTbSJPo8Vmt6gGCj/w2H9AHOk
         QbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962330; x=1796567130;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        b=xUhOy59ypu/7nUh7+Mn85YbqGbEtZXsDHyHaKMto8aXl0vnr7owsqzyZLN86JEDKE3
         BtEoMYse9+wCyVeQiigYv+TOKDFNGL43pqDK2F5sytkTZrVUXVG/Eq5yG6wQ+XV6wMJX
         38gLvpEc67AarSIjEjJhEpDiEe83Ft804RVmIv18U/QWPpS4OdevBjEclhAPZkjZV585
         AQ/MWoTrPQ3yi1BRszI9bhoDpS4sBe6qfp68CN9APn0Y4O6hnAlcJh1PrZbcaRuAZTpb
         7gAjlEFay/tbSX8pSFJOHIBmAeC0rwC7r6Y5eYkw+hIbsUB3GZ3de1nLTTjqSU4yFn/K
         oLEQ==
X-Forwarded-Encrypted: i=1; AL+hErH/vIkBHNl/AXgxi+WyjPQZbU+bk5kcwPI464B0VM8UMNjQk4LERyu/mvczTM2SeLEm4iU40wqPBNOC@vger.kernel.org
X-Gm-Message-State: APuU4Z9n1H0XqJ2iZdoPJdcPdjYUyjDikw0kUs1TCLsFauz0ZMx7fget
	R/QJDL8VTBUtAxO+6Y2noh9MXkHQ37peStSzikyIXSp4DkE59mUWzA39P4x8upvY2b8lEUoEK98
	4zKM9YfW3PT5BFTPM0rccL/ddgWi2KR8=
X-Gm-Gg: AZFdTZfhHDkcIp95F2NO3oVxT0TZX0Wyo204j3r61mSpu1vPgS/mx7QECX8ZsMxcnhX
	L1/RmtIyJcieHxNylPf4+GLSzL9lDO7z/Dd1yvz+r4YJ/lEQR2sTjgkHTohYBYsrBclGR90djE6
	18eWWB4x9hcvOzDbsJh3/zm6rq/cb4zwOZsuEHNB/p5YaD0rJqeb/lvSdvNWwaLQ3zWhAOBBqGI
	DvCTixKCK6fefZ1fewMJK3NHQWMrLYHT3PwtOcLtAXatBexpW/m7LDW+QiH0gtkI5e3KrVwHUmU
	CUc7isMFv0P2UVDDAJ7Canxr5zCe3dLSdUL0X3sOApb0hkLQiug3jwqoEFYo8tywwBh5LGGo0CW
	CDzgfwCXdgiFfgPRKTq0KC11hORVSQw+WdehoBS8tPR5hBnXhFdi2H/CcDmwx/Kjj0nMO
X-Received: by 2002:a05:620a:1a16:b0:94a:934:6e8a with SMTP id
 af79cd13be357-94a09347012mr2576918985a.32.1795962329601; Sun, 29 Nov 2026
 06:25:29 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126201959.28743-1-prachodaysutar7@gmail.com> <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com>
In-Reply-To: <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com>
From: Prachoday Sutar <prachodaysutar7@gmail.com>
Date: Sun, 29 Nov 2026 19:55:18 +0530
X-Gm-Features: Aa3M54pHeqQUbWfVf8l2ID9PhuvjiTUP82RYOdmXkDg5OFuXJcFtfSxAM7fQz9M
Message-ID: <CAPE1b8XVOmBtyocoyXAnLQZY62xunSJEFvVtj=2SJsauG+jhEw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Add TI BQ27Z558 fuel gauge support
To: Andrew Davis <afd@ti.com>
Cc: sre@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pali@kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

Thanks for the review.

On Fri, Nov 27, 2026, Andrew Davis wrote:
> I thought you said you tested this with the fallback? And Sashiko
> says fallback will cause a NULL dereference, one of these must not
> be true then..

You're right, the test note was wrong, sorry about that. The testing
was done on a vendor 4.9 kernel with a local backport of BQ27Z561
support, and the board DT used only "ti,bq27z558", not the fallback.
In that tree "bq27z558" was in both the I2C ID table and the OF match
table, so the I2C ID lookup succeeded and the fallback-only path that
Sashiko flagged was never exercised. So that test only shows that the
BQ27Z558 works with the BQ27Z561 register map and status bits; it did
not run the mainline driver. I'll describe the testing accurately in
v3.

> First, the `bq27xxx_battery_i2c_of_match_table` and the
> `bq27xxx_i2c_id_table` are out of sync, so we match with OF
> compatible, but use the I2C ID table to get the mach data.
> The OF match data is currently empty, that needs updated.

Agreed. In v3 I'll add the chip type as .data to every entry in the
OF match table, so the two tables no longer need to be kept in sync
by hand.

> Second, `i2c_client_get_device_id()` is only used as we need to
> fetch the name, but we only use the name in `request_threaded_irq()`,
> and we could use `client->name` instead. Then for getting the match
> data use `i2c_get_match_data()`.

Will do. For all existing compatibles client->name is the same as the
matched I2C ID name, so the battery names seen by userspace don't
change.

> Third, I'd just skip the fallback stuff. If you have to modify the
> driver anyway, just add a normal compatible and use it in your DT.

OK, I'll drop the fallback and add "ti,bq27z558" as a plain
compatible, which also matches how it was set up in the tree I tested.
One question first: once the OF match data is in place, the fallback
would work without any BQ27Z558-specific driver change. If the DT
binding maintainers would prefer to keep the fallback for that reason,
I'm happy to do that instead. Otherwise I'll go with the plain
compatible.

Planned v3:
  1/3 dt-bindings: power: supply: bq27xxx: Add BQ27Z558
  2/3 power: supply: bq27xxx: Use i2c_get_match_data()
  3/3 power: supply: bq27xxx: Add BQ27Z558 support

Thanks,
Prachoday
