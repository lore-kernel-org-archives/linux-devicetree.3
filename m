Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798051070;
	b=bxq/v5hb80cT+akyoc0PMMBWkbkmXeyFDUgDFsuXMVPPsZX9Ic+9lBGUDLedsZmG+aop
	 YMqz/fd5U/joQf7TVFpqzlbeTxcvsZY26U6gRA+uYlogZVWNwRzsE+QteOHeRDdrO4EhS
	 Y4eluIbYOOIhztMxWU7xvwkOVR1C26cAGlJOzzqVIcchZl9lb8opMkUUbYL40NeHxN03/
	 waKEj37uGYW/S2u7lnvcyo5lolCZN6okkAPqcMvQNqllibZ525Z4nXzInoDBtbuf8uwUS
	 8WsYCewldmUNs0uqYAc1lQFkXED8DWf9IkysRYtPEUPRTMC8I6u+JzhAPcodP/jCKww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
	b=ZWFiKOPBI7wmUxJl0HtV4lPs3MueerF/nYvu7QWFsrifU29coR4u/TzyDck2TZWEnCdh
	 aF4j3TSrLPTtp/BdUyXBfTbzR95YN+87/YQ9WiuTn/Rb7hlk5dP040iFEzF6L5/mC84Mt
	 BLurtTy1DtyM2FsyL3pSeTQZPxlRPEayVwuxI5jvM6to6T+6M2Q0pqkHQaQXhlyE37Ddo
	 TCY9RDorAYc/kQrNVdulxyi9ac7y7bywPR/igua5kERma/DzZbF28UxZh241GBqisGOqR
	 1fBnr4ugwMfvj1mUs6SHF+aZHc9Wm2h/ph2pbAIEtZmTdynDfxk/k4W88nfSJ8bPhVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F4F606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c36fa0so1897059a34.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 10:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798051069; cv=none;
        d=google.com; s=arc-20260327;
        b=ZB+RGrrLz5xvxDVJzNGGSL0LwDEYqOi9XK8hdBz3953PGmiMdoqvsPOgsgDzeLSxkt
         1M1kNwhKPui2UFaiTlCC/ZOQi2NhEYGu9EJIoCeXIxISdDY+mLWyTCO4lOVkicOpZDov
         CKDmztr+jeVp6GhQfmTwAZqi2FzK1ARoTN0wt0KbnFlBg8zZOtfeSVO3gnKhWg+eB4pi
         6w5WUfC6SHCIdt1nx+NyC8ZK/DxUFXPrXxVjqs+tjeyMrEukH3UKsufA/ezVibgZ5Vqf
         2z5IJAu7B1LxA3cRkPS2w1M8HmmfAsPLgxeGMoNNanrRf1e2MrHxALU17Si4DlahumBY
         NUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        fh=pZ9TAxh2YxQD0VL6CKkHo+hvmgz2w5QNkbFMD19DmYk=;
        b=EGPzuxPMOyY/LhSZFcGAs4eqMHNDtkap/EiUuXKt+SrQxr80qfe9i6FLnSEL0B+M0q
         PyPmR/CE/NhQu/jpmPno7stlnQHn0XFazZS+BqSy2HbQv+2srxo4Np9vr+f6yI8GjAs+
         /2LJj02QgfAhnjgZPJvjDmTBiTwjIXefz9OcbLsZ2g4/cb797W0BofKkqg3FxEDf0+a1
         QhfunmvHC5WDETgzucRK7hH0OgHXn8uLTs8GHXML4Q0Xud8T6NUr4P7gBiZ/CAz1G1t7
         tGL8bysQJOYClWFuK/ILQULaEZoZHSKc1ZmK1PWpkh8Pzjb0rqWOdgHDPo5qTYy74GAr
         q/yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798051069; x=1798655869; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=AJqTI21evZXoNZ2sJs6bjhhJj368vwgKXCphVzrN9eIQJYjb96wybg6E97F4n7Ew3N
         zEEGmcyjg9NaMXILQ5gKcHexof5Yo0oHtDVStezC/yQEp9jQv6Ajfp8G3eJoo2NPHWJ/
         EeRGQHbATC+vB6a1cRouJBXA87l+r0agXxz/rTzfTOW4dAs/kqjEY3fDZmqwmN9NIrzE
         oh0Ee7wpVS+kFWsHPQvQd0hZ8meyPy5E9Qyh9GxPNhAZy6Jr+lhwooAei/o6ZuaCHwg0
         vgtvs85Axma3TsuH5w6/A9CwZE0h2VXNFaf6xi/6glo0W6xjEnKqyU4dfu0ph3rUL40V
         txYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051069; x=1798655869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=LOOtnZQU8Y4EAYIbiQh90fp4qFMCKWmdEJks30sdGmwguAP2H41q9PzhDRaIIrCFwL
         I4TSDG1XOh0xmuTCecAlpZp40OtE7wOEbeYRjaOtqc6QmAwUkJnFYfOfrQCktssj4euk
         Are3aH4VWOdDj4l7ZVfT5cLFefr7eFSg90XnNGfzvjWVIHFsDlVsgAHLnBKD1PrFbdcV
         WsUIZaUanQe9vwarfYXsReTrPTjoosRZshDSgeUs1q+0vRXXulIJYjUdDaHl6O6ThX2B
         WG9eVHup1OyR0H45JTAdlQR3U40OB5AwhDfIUrUmnxJDemTJgEwp/xshSTmZwLa9Mr3a
         fI9Q==
X-Forwarded-Encrypted: i=1; AL+hErE2nlIcZf5HsdHSZTN8OkWTLZCLc/M15U1cvCY6uos5jjyYSRlWYJGjHr5A9mres3Uk5VfBnsK5IoES@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xp2TzpOm5ASLG8EVIX6C1mQ92lFjb7HbzpOEPN9hmZQgrLlr
	UvFLRy8Ne1NnO47dmd+Xmi+Qqr5a0W42OnMHBE9wreHC1GLku3QaJ0XUOy9gxWGx3Wbp89VwRRn
	9B3mFrQCKLGFSjUb1iVqdSEiRGM3N/PY=
X-Gm-Gg: AZFdTZfd6TFbIeuMzD6F8z8tJf+9XmI0TPS6Qng1l5/svYWksm+L9YH/lXe6HSEoXGI
	A/JF4v3WYOxJ2tSRxI/gHP6COgCXxfXDzh/yw3unoySZO4zvAfbsUsgXlYxDzLuIOwzYLsCZfgQ
	uwl3jQlGgutsjYn3tjzSsLwHfgc7a4lFaMbyQ/1Or8quy/f3l7h1HE+tc9ZFoH3eVTea9LgpcTx
	w95gGGiUFAaz6gn5Y9Y27rKBYI7XTeKj1oaqk/YLfA3x/hYB5NLycOn/ZvzjlxWtPqOpGViz6G4
	N/sdjaYpniaCUXJOT2iIp74wkMYw0KMY1gpsaJtis+D8LvrqDMNcX/OpYGgiqO36P1YyazR/OEH
	OPcD/aoGseD/jx/V4arFBMatC6iVuzRqltzJGJJnkkp5RVQ+oddEQp6SoS75I
X-Received: by 2002:a05:6830:4c08:b0:7f9:555:1df0 with SMTP id
 46e09a7af769-866840229aamr4022397a34.12.1798051068955; Wed, 23 Dec 2026
 10:37:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com> <aypRUlGOmcN63u9-@willie-the-truck>
 <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
In-Reply-To: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 15:37:12 -0300
X-Gm-Features: Aa3M54o2s8NqT777s2KvoamlM1268mGdWjP4-wvSEFjGNUu5rT28BO1E7yHZw-k
Message-ID: <CANxzQdHwqY0p5Yd1Sy1jYUfadio5xTeV21xiXiQeyqkiOBe0Sw@mail.gmail.com>
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Val Packett <val@packett.cool>, linux-arm-kernel@lists.infradead.org, 
	iommu@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 02:03:45PM +0530, Bibek Kumar Patro wrote:
> Thanks Fabricio for catching this, and apologies for the mishap.

Hi Bibek,

No worries at all, and thanks for the quick fix!

I'd have been happy to test it, but the only board I have is a Moto X4
(SDM630), and its GPU has an SMMU-v2 rather than an SMMU-500, so
unfortunately I can't exercise this one.

Fabricio
