Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=GNrcgWisjhAANcbPQ+bK+zObOSyDu1PefSReGxx+QKZS8tnxdIsIQxrSpKld2tJGcheR
	 PaAUDka1JT6vQFr0WWR2PDUC2NaAdsEs+cqX9G6dWAPZWQpnzpEnFmjaTTY/CM5NHQlYs
	 jcgMWkDUmofxgd7onWnHznSZPfJrvsF66ZitTFAQrp0wMamYMs6by5BXLVcmlB8uXJQF3
	 BQ9jLpDCMHTOpsvxjjE1zRtt0CGYILiwrmlCmAKFIXwLO8Iwl7XCWTPkTyZqrgKEPArzr
	 fbAxtqHAoBT7+llQx+c9smopf+SibD75ztBHiKX1C4PVsORFNrdcbGNKMEU8p0yA7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
	b=caWgVbtQwz0cZfqBWENR2S2X02eeM9FNfibRI4QEHONy+NUo1edRPtugLWrYn/Pmg+ly
	 VjSm8OP4CEW4JjjWuPktra1WUYfgPhctQNTvwAVOt/B5TKWuseUr1GPsZy5wZofl37L1J
	 cgO68Q0lrMQ+iV/IKu8LG7LTWyiQF45HBUB3Oho/L2IC1z/VRSAKSBnlYnmkoJLmLApuf
	 VAu52HAv0iXZWdu+9Qe0qsF6t0osqXvYbv5W/EmCtR9qgLKKLIOrFgyTQqlESbdt1pxni
	 q/LdLAKGo20ATmB2tVv6lDO+KFF1SmhBMvR/83+OVLHdazNtqw+/B7QmR8oTw+sqn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31AF606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31AF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2098565eec.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351040; x=1797955840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=DCjmDYKQmKSm/4VFY1fu0VOnAF8vEIWVNS7eER1v148dH0R1ueKgo4+G49ZT0OehHw
         i55mQIr4gmX+l50vKuhKxJyxOKPJOAUn4Q32v7zWDvzJ5xxr9BzCKSwH6GdDyFIZxQLb
         Fn8GUQWfqaXW7ESFhLw4oyDmf615BxSXSyToaKqAaq3YqF+tJXJq6E4iojCADmx5Zkp4
         5z3lUw+k/IXoch/8TKyzla1L3CMx8bk6b29EQ9RDRKZq2Hiq6JhayKYoMTix9Vhva5vW
         Ee5tychuTDSyVtGPjWVQ/I5I0C8Zar5xDuSPPG8Jm2wCQnZ0770FLGVbF0WMQNpXpMGt
         DBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351040; x=1797955840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=ajCnE2lZEXcdqQ+yt4HrRevvtWSubCSuHvkx20fMMCei1cZ1O1mjazJTbnup+aeJtu
         H41ar/U6391m+TJtS4e8UibdSKNq9jOrt+WTHc+7t6OxH4rgrWe/gYBNbaDLUkq8f9OD
         LAiAw3DPjo+1CHSXDEoq70XfNolde2aC+Mgv+S0S2nauhSFQazNn4JOq+qLNenUwQkyY
         fjaoGWYz44JKjudqFaw+MzDf83TPAs90e0vcF9ytTlotk+HUTR8Zrrntm8+2B6u3O3/T
         N+Jv9Vs2+Yj2BGTZ3PC8g7at5V8ssPomEWnHTtdcmOqSBIkRdOgcfkSooB3ETmI5ZoCF
         8q0A==
X-Forwarded-Encrypted: i=1; AL+hErHBJ13hP8T9sFBRjE1HvxGs/rgBryMvd5j1Nm81oiK5V2cbfmrqBQBgY/dbIVCwIoZCcJZsxIOqu2gH@vger.kernel.org
X-Gm-Message-State: AB4q+uHYSPvX60Khqf+1UOhmIIOM+Zskyic9oFD9Ciu/bYlDh/8SelJv
	D5xxd/X5whzt565KqdEaRTCfGlsul4qH8qFN/yzvc3zEX4CajD8JG73A
X-Gm-Gg: AZFdTZcctLfUPCWqTEIEIsELQT69GrgIC8oxXgNbf5+obZqr5/aWN2gZ/WKWDEG0fO+
	9E/HGJO1V9WDZh5ZEoVSQCT6OjnhmvQSeSwMGqaAF/k8JKeQm/1ea04aJqVNp1/BiOpxm50hlNh
	ts/zeLGN0bHZjNUcCvqXammIp6LZlPWTVslO1QpncvTSGdXDifISiSakL61BVoybpXpkieiQ5aS
	GEeE2mL4WWEJ2q6GUA3Rfv1Xoy6S29quPfVSEI52/dMLyw5GyzGDIjDerh6Rias+Qk5dNVK+onw
	TCQH9AFZhFvOZZeZSkLD3DrI1LN2FflwCwtvwwhgxnaRjZnjtKGkEskPZLvJTmf6SC4xUPZ3Gkh
	zZDJp9Oipsc6ydQ/LY7v/AxQuZea2vmhhG30gc6p+a5MK9AoAndodtRzn6Km6pR3KWneFzjDEui
	rW49HD/n3duL6ajRrivogmppqS5yj4XwYuCyjQtyJq1u4KniNpO3br5WkvB7udZ2+FA0mWmV8k4
	0CiNAeVT3ruhp+jVVKdPFgNH2WQB8Wmb2TQy81jUa9WpMIzGK4sk0qX4r9/jZhpJr76UknYmNcj
	tNUYyZZh1IlnHadfW2cqsJh8FZk5rrEc2wBze5xpX+LoelCA1IyLSfBGdrgHiltm1J9wXjRIHdk
	=
X-Received: by 2002:a05:7301:9c95:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389fc90a02amr12085202eec.8.1797351038264;
        Tue, 15 Dec 2026 08:10:38 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:37 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 16:10:15 +0000
Message-ID: <20261215161023.2055073-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-4-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-4-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886 here the manufacturer ID also reads 0x01 (0x2e = 0x6601),
so the comment holds. The SC8886S values were not exercised. Test
details on 6/8 (RK3588 laptop, 7.4-rc6).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
