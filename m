Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643524;
	b=NVkkHvCNjXo05RtgGg42QKLfVMBPDFH8tEPdO0sG3auKmEz77ednfgBTrpulWVezYmh7
	 qSgUtM1wg+ZcjZZBkZcFliGFmBtZpzU2AAeB/ACLHlaqp2qPpIlHwHIzrLO0CHqFFrE/i
	 JK44JRtJW4biGKNeDcxOQOa+Q24WdPRqChBqkXC/wWdYc1AKc1hr+apbWaciCUas9PGvc
	 YqxLAGG24qL0sxvAe7P7vLxKT225d0uOMe12j5te727/UuwpYI5ZMiI8C4iPcZF6Lr9FC
	 +bVfVvETrgAyzV1oil7NIPpAv2doqSL5SS1nOgOfX/xPRjbCtLoaJBrw4X0V6QSM/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
	b=bn0Vxie3xt+JB1x8nRiPuhzQyebiidJfB6dtXiviB4RjMc/ypaPbrH8W9dvZo5/nPlkJ
	 BmdBukeJJQdCgnl+ZSOIe5vOghMPbUUkHMKEvlzXXxeYxgBp1FkAXZWlgrKKCY2kLdN6/
	 CKGF34vKIc22bWDL6ZyEtctQsH66GrtvR1DYSMBUlXuVEgcCFW/ED325DQHYNB+2Kxi0e
	 HNSKqhhHQTEL+kofkgr23FoRHXfb6OTiIOFgHaOovOngUDxBy8Wt+GDG64z6t27dPtq3G
	 igXzrZ3HInae9JQJDryo3x6mfhvglKGbPFpOf0Cl6SP97fNIqI1S6lgwGcKlVII0sPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbpIu46;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F51606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 15:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F51606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbpIu46
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9a35c189ec1so4037237241.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643523; x=1799248323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=tlbpIu46EoxInrAHgMDSyfaKf40RYPJpTfwAWps35C9vo5pjau44yZDxMPSAnwGwjT
         uRm7HZegykIO5YYK5XxVpiULuQlxFiZ5sabB9SuP0sJ3HBLlKOb1hsEzBC+915iW9ond
         NYqJlaBxX6wfueKa10ZEh53TBqAHwL2x0Gq5sEeclfEnEyoK2xPVe29H4mOaSp9YWEGA
         Z3JQom4Q8BzCPpjpUYPNGVFdFv6uTFaLXxSjTgcVweSaK9SXU6IaHnu86rwKPYz8cmuu
         8gG9R6b0f1u+r3zAhe1+ZGd8pSz+rUhES6AakfDm7ACjuaUCLVwZn7w/rXQqbjV1ZdSd
         gKiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643523; x=1799248323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=H7Asl0KNmDc1xtyIgxGIxMDP6WtCTgmbviertL9S94OSvLTQ1etWWbIJ/1NHQWxq/3
         h7FmD3xZKhCKN6m5EQA2kPhpRKZLee++tarKvx05ACksGgbTOBFK8gG12yC/P8snYZA+
         H6ZFq/t/JVBielLUQWyCLYafJBw28iQM5u8BOqKVaZQ9ZdQBLOtDtY07DCZGQtZgpS53
         cxJ3lDtLMyWgrKW7ncmKuPh4AvMhczeo/11dR63VrXyiZEJkIR1wFvIwhTKZfLlVZi5d
         VI7u2QYl28+xGhdj1hd75PquWLRQxV2yKQOD5Y7hBIrlH1rXdGtIEXeF+dWwkobfbhMQ
         dKQA==
X-Forwarded-Encrypted: i=1; AL+hErEVidSMPgrUbL+DZH1u20CAIm8Y2jhAx1XSJEohYpKnrn1AeY3UBcqD74vOQDd1tE3O2IvKIVd+8N+K@vger.kernel.org
X-Gm-Message-State: AB4q+uFoNqVdTayeJ13wrSDyTfx4mufF3AAr40L5VwK4YhUHLZ+8O7Ae
	1Axd8XITps7yFxieTszUy6Twl0xbdcTh062z0nlKqX43DczbS6OAMtSD
X-Gm-Gg: AZFdTZfN3sWdJQZTn9Ui6h6NboxHIVtUs4lpyJuku+nrAKMk2cftQL4zAIONyPy+AW5
	OH+1Jhe2zt2NMtPDY8ZnEJ7xyY7Fn7MbuJ4F8txQec4DXjiGikPAJ93igI1odtWOt2nHBu9DU+A
	TV/410QG41Wv6PGKz6hNAeBXMRHPf/RBxzOkNuHkwHhjsk/RXCzXy9MzcamZjs5ujH06sa8w2n9
	3aCEx6C7YzZTxYyJlvSr85nsD0f7l1aL9yw9DZq9ULQjb3sy9w059BZlRuUKIrYesvZsRDE43vt
	A9xXL1Qlt6NpbBTVSwr0Iuja6Ombddu3oKS5GK0vnrm+eeB6YlMrCa0vNTt6OikNRMW9XwbfeKt
	U/DMQX+pkf1kFLJwzMmbUroDBI1lzqsfTVmwskX+1+n5sZzOhf87bpSG4+VOKfoPX89v40r+XQP
	BJnQzA6WeabuvdcZ45hON0IGNdrC7f0rN33gxjnpXPf58SicZMHyJDw36/2sFeMGO3NBMLnTmy9
	XeLEIoq7kHL26jXcTVfuMvyZtfOiCKR0dlON6gcxzPJ5OnDDdTM0WLNyAazRE8DG/cYQylpcdGm
	tlW/MDadVhhKmmrdAkfs9yZIygEOBLux6/OBGD/SlqB+HQuJlDADAZwgg+M/ZvJ1mXgSxNROR2D
	p07u9jjnxJssL7dO/PsgM1xG4O2nsQmDfEp3MY11DT2KJ+L+bZ7U=
X-Received: by 2002:a05:6102:3912:b0:7dd:7b87:2140 with SMTP id ada2fe7eead31-7ddc010e2c9mr8308127137.37.1798643523062;
        Wed, 30 Dec 2026 07:12:03 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm221010476d6.2.2026.12.30.07.12.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:12:02 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 2/2] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:12:01 -0500
Message-ID: <20261230151201.75107-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229225313.GA3522784-robh@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-3-zhangfeionline@gmail.com> <20261229225313.GA3522784-robh@kernel.org>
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

Thanks for the review. I am sending a v2 right after this mail.

On Tue, Dec 29, 2026 at 04:53:13PM -0600, Rob Herring wrote:
> I'd like to get rid of all users of 'name' and make them store it
> themselves if they need it [...]
> We also store 'name' as a property. We could probably just get rid
> of that

That would save a good deal more. It touches many users, so I would
keep it out of this series, but I can look at it afterwards.

> It has never been clear to me when we would ever need more than one
> try...

The loop over the names is gone in v2. I left safe_name() itself as it
is for the nodes.

> And we should probably modify the node names rather than modifying
> property names.

Agreed. v2 has a new first patch that creates the files with the names
of the properties, and only nodes are renamed.

One case is left: a property is added at run time to a node that
already has a child node of that name. Renaming the child then would
change a path that may be in use, so I print a warning and create no
file for the property. I compiled the 4369 devicetree sources in
mainline and found no property with the name of a child node, except
for the one that the unittest has on purpose. Is that fine with you?
