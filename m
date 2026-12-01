Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115240;
	b=B6uO38yY34Kgud4TpzT+IMUDuctVDSl7WyS2ViPkvtQALbusHz4XFbrtYpRJz0sX6KFa
	 8JT9sPRA9p7YzmQ6DvkdhunClw/WiQXSvpKKmhFsv14J9ilKRrAJjCQ2cZeFOMU5MP98p
	 /1UB5QwxVK5P6kexK5qUekx0ez6jLu1ThsZ7pL90+1jD0CVh5hyFi4h//kAu+IoizULIz
	 slvC2ObEtqP2s24zlYv+C4AzhMpvXVjWbv2HMEtdVduE7vibupB8qsJjoG7X2ZWPX1q7u
	 HntpehP1JgeYg9pTz1jSXWEtNhsGytDw/8iech18lv5SRWPN4uI0h0yL00uTcbRQWcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
	b=SA2V7d49voEfEIyhtwiRlGV8fpqM+SQZTXUhiUjlfDKMsapyIOpiL2k9VgcJStaW1FTY
	 nJx9EJZRNFHZj2VE2vjbwUmdSg3Ltwnx20iw7+9xPD0Vt/0gF/dopkfVbnRO2DkXr8U0B
	 wWbH867IkLCH55vi8fPniFjo1O8JZONvh3D7TqoK+CGwcTzElfLgGmKaRd1gZpWh7jlwh
	 octjXWa4EPzryH+eHc0gZCc/OZCy85Qz1b2VaIzdNUiZ0BAyV4VLyZNjxDthbnhAm/T/z
	 +wjja7YtKsclKfbEW8q5LuY970bMbF6lnZS1eQ265NoSTq7cFn/9C9G6HzgDQuFgHLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EF8606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b563e32936so7063359c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115238; cv=none;
        d=google.com; s=arc-20260327;
        b=ZlP8oHFbAJWQPSXoJppF1QHwhpssa+H4F9IGV/uqVvMR19f7jJlVDNHWflwIexnHFY
         XW2E3kZU0qEjJzEIGDFE3O5NIY8NrybIlB7sRvXHPK0YOSro0gOz6SWFTugWfmYfKI4f
         ynU2any5NX78Sezoki5x152QP1hiRegj0UZzo+DbKZJgy/KAvo0qxaRkKvWaQm/ui2pJ
         zuZXAVFfRUHopKP0k/2FkSic2kR3RHNZZae1Zz7hgdgFhU99LlxblPLKLqknpI45s2gN
         fKVN8X51raqDGVt8rGfSKiHPppMPxZlipl4QOV4z3j3kPAweRee1OikCrO9GqS814tdo
         xJNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        fh=y6ZWY3LGiyHVgocZqJNz3DpbztJAvk5N9PgirE/6wBg=;
        b=O3ytXw7j9x5SwNTedXjz4CzQG9zkdqlOSY2WhQGVqeT9xR2yplx6+XNvGOQZjpRvf2
         MV5lacyf/OMgWR7IK73APjttyJylwApOkFfZgdKXxKE/xT8N7Dgu5or2A4yLEF0eeaz+
         HzP8/kf4Xp0UULd3fjJyTmAKaddn+vZzkHI1q6TceZO5R7FQzDy64JE697LI3iYGjSec
         6feyuXtSJHcgUYtqs2XpUl+9Ax0AaS559QrKdHAQbJaQ1odUrKUr80u+GF5g5x2/Ys3D
         oMIaEsvwO5lNwT20qnMUOeQRNrdrv1fDQNXpHwxvPeZR4lSj3EQzhwHmmsQkJt4Rxyva
         K2QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796115238; x=1796720038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=wNKidoCB3T1m44m24yxUtRQerrMgLO1Ziy9HjxZ2BNIe1vDu2WxtWZk+6c14mIENhW
         lti+L1OIbfpql0GVJV2IAB6zVCfxFPf/GakjAp2y5Yys2FX6hPbdFSAstW/MikMHZhv/
         fodEdXsnjALGMEWIDLXN3qBcKZ0qYCQS4DtRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115238; x=1796720038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=Kbnoor+NYj8RPbyL3I8GvBsGN4uXsLFwzgs0Cx5GD2HCSrbCh2d9d0ie88aNSDNzDx
         VDj7fby9pLom3AJZPKr0i7Rqu4N8b5/sREYQZ2evEMeVAxnrEabFyEeCdMWaHe9O9Jfu
         TdtUVbugPpzmWMt9ySowI6uUXivX6c0ec/C7J6tYcgSSOxdRmO3O/b7itjso7fvLghgG
         Em4J72BKv8FCna4i1dxKb/vNBDUgBt+rbEU2uQ6GCy015UY2Z0zakG6rHPO+ql74y+7a
         9mLNxsbjJpAnTmNPvjz/Zkvw939UHy2EeuBZNJxQxBrJPEQZNXV0f9JBKkkOTZ3r4eAu
         kwRQ==
X-Forwarded-Encrypted: i=1; AL+hErFQbXpNKeC8/clzEXxFjeVRa+6k3GregKgx7ObrwZPkHJUyko+QL+V8NGy1bHpao0PT49ck6fYzH6sO@vger.kernel.org
X-Gm-Message-State: APuU4Z8sSfBkPipHBKjFaa4Oc5ClpXqot0KIgOg4pt98jp9IfsSd3GFn
	HUB+V0TWA2h5EShbcO9YV7n2LfgVSixDQy1QMxLuGLY7LjXE9Ntgix5oxCL+XyPA24LAHfwN75G
	96Ny0jDE/WQDCIVDFlXvPQXeNPbbC91cQjefVbk1djg==
X-Gm-Gg: AZFdTZchLxiNId8vslQ4cTaQ1Blb835udiuJ9UDDeB6jf1Yyp7blBbM5+DGqSVq5EHf
	g/1kg+sMc86uFbw+7NgMWvMbUEcgAf6zSlmlgBx+1dIEDDYy46PLi4c3UZufCiP9asZVfQcELSd
	2GxQe30ztRC5HtVYotlEGWmCZo834GGXq+PrOSqMCsZZTNFiG755MzWFfr7NgyCCCg0/YVGEeYT
	ZNqZaR4KLBTxiqbc99ZEc8yA+mbuRryS3SAMUUpxTeJhhmKIYt27RaJSMt5zD8DdWtQITjy8jK8
	OLgWgOlo0xkXkaSNzOSb/JCdEaaUZOVykqHd8pskSqD9YcRhUWJGPbtmlIUFi5UIm/RGi6mPTzC
	qD4b814+FeQkt5P15kShbe9cEc0VLGRsgKZI8agYoeD9fouPc8PqOg25dptKhdtfET+RTFg==
X-Received: by 2002:a05:701b:2514:b0:16a:c6f2:60c2 with SMTP id
 a92af1059eb24-1b55689fcb2mr34337828c88.12.1796115238463; Tue, 01 Dec 2026
 00:53:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-1-arthur@aheymans.xyz>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 1 Dec 2026 17:53:46 +0900
X-Gm-Features: Aa3M54qj9WuLOCmFFsIdh5Tei_yrCt5TfCHVbPec57e-lZmtnz3natJFGA79rvI
Message-ID: <CAFr9PXnVmLcbj3LS0L5aOOMZ=JQT24Vg6ik1_nuUyjpW9uih7g@mail.gmail.com>
Subject: Re: [PATCH wireless-next 00/10] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Arthur,

On Fri, 20 Nov 2026 at 02:50, Arthur Heymans <arthur@aheymans.xyz> wrote:
>
> The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
> boards such as the Orange Pi Zero. XRadio likely bought the IP from
> ST-Ericsson: the XR819's host interface is based on the WSM interface
> of the CW1x60, and it reports the CW1x60 hardware revision. This series
> therefore adds it to cw1200 rather than adding a new driver.

Glad someone finally did this. Is it good+complete enough that I can
archive the out-of-tree driver I've been looking after for way too
long?
https://github.com/fifteenhex/xradio

Thanks,

Daniel
