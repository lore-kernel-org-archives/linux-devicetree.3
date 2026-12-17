Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520034;
	b=YrmBa2U+PiAnZk2np2K7KnDl/HR7+iBzRnuFG9/HeP+vMHsARnzEq8OXivd36A/WDbpr
	 LtHlV7bNAJUrFp/g6FRmrrMSMrZF9EMlOXfAiFZCdeTYZ6yNaL4zMYz7dLefaAjD6rS/p
	 FnOeNi6xYI6MfuVbQC8JPZrhiPpQGe0j1ZXCu6+kwWRumVFphPfezcJvWOr0bPx/Qdk84
	 tXDEXGktFVTrpugpj4q0wmxW9fYVUqqmEL/k0JuqQKfX1eMFtcekOpUgGp39mEYtVcNya
	 yub3crZjxQyxwPbQldAapoQRu4dEMgMdWBJ8qK0KK5drnNply30Ch83b2MuphR3h+IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
	b=M/WSvQEojgd28w0ByFZchG3SVtR3Ejq3RuzaZYqVHGd7aVd/z8gTNq7kQ+HKgJyJ/If+
	 KAIAIO2YqYcMaDXoBVfFeiS4hNQhYgPW0/l6o7a3jv5yD+XdTQbRu29UPlBEoenPiXnNE
	 gEiwBOY2120s2mKNXjV0Cxd5BQBmvwANAw+EfuoruY7aGcD4a0CHI3BOEpt2xCKCvJsBg
	 Vn/9kxtvxqVoTiGzUi1MtT1Hylnn1To8QkYsFnGOf8wNOasBfSOjSAN0ZhdM5+iHjoFBS
	 W+phoiF2MKTj1nyiNA3WNKvmu52/k2mGO9CKo/b/TznL8aTobxZ+j1Oa3DcXiK+158Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZh8aV7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DD3606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DD3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZh8aV7h
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55995a9ca3so121233066b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:07:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797520032; cv=none;
        d=google.com; s=arc-20260327;
        b=EJZtL5BHJov/R1xdNkRliawPbrp32qE6dPBSVcF3vp4l3HN9GQS2ZEZwQWj4bzJZN7
         jiDCJ6S9oYcTj1Y2sPRAMBTBt1Cf3oIP9hbYntz+qM6HlDOblM9kPMIG87Bz7u9FRuGU
         iFw3AStliHdWiDk9YPTvLz4vlY+1nPfk3iOClo9AZ6GO4TwrAix0HEkogo5xYI0bNybJ
         vIJoVo+boabhSsoK1fP47sBCA//vIyy2HNEqZZ9o5fAFlKVTH82xWaAyRILlVuWhLSsk
         qQSxSyC54bEdxAhhs22L3J17A1xCQX2gH1RE8QhY38WNRJFVL4v7WOmp2qcKsBccUI1L
         WjOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        fh=3KhVZt2BQ+PtujqQDZbJwrQ20eMe9Qqdgd9yeecm/jQ=;
        b=oyq9wdNtnes2Xk2OVCCmRE84iATfBvHM98J17gos5ksWiRXEo30DXXdPMt6pQUozGm
         ZMtDgn0npKjziGNRVBihTvRsmY52sEKxzjZdXDddZ/NWbOGWMylLKpy4ZzGSvl7YSCVg
         VCXfDi2H+A3ubI6CfqBvGfIA8SlOmh3CU0tFowyxlxUBm3pkawiW40LpjBjQ47pfyhND
         ggPNtNcHs5V/IUGZMJlhX/DlPyszncZxyJYA08fXRMULUAHxIxMr8arGfq3wS2dKENAp
         QpASzIaC3LCs1UwLwFZVus96N9KCG7upT442giqjwjWBgKUXPJr33hCXbIpABZaiHgml
         f2PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520032; x=1798124832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        b=sZh8aV7hWb+cV0I4Gvwm9+fG+5Ccv90Sp+iJwi3xlPi4gQpXLDbm8JmWweJI/yRIM2
         hsTsAxmp1Q7jJMDDp2nmgjDV1jnYGPRnOenO6OfGVDDJ9PoCxIUSbyEJL+ORIjNUMF5h
         gaxs7o5lIWQXKLm0V5goy9Payw4oTmcn3C26u1qcYcmPqLAIETMHvArK37xBQLxV12XO
         y4rKH5kvXs3Kty/Bw/30jdIAIZk7bTfXa3Zv+I6dD9VMp14F2IP6OAxCqBWhkGqbaoJb
         6K74ippfRKy2AhAfr27TPF5J+y/6PyuRXWYpPPNOqxrXhuVIWEeJWVVaASa0ZUB/Jcx2
         9WkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520032; x=1798124832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        b=yKQbsaHezsJmnb1AgqaYxHQBslcsJLL+FgTC439bS/pl82e+TC5K0AAQn7v2SugNpj
         JZ0ZOlGuISn+RVNl9mKMgUoJFG57khgARpk9ebS5Zzp7ntpC7chLYiMgS3PBkrrpSZUO
         P0KHf+XC2TdAf/vHe4aNGmdWW4lmOydw2u4lACQWbm6sJqIQq5HfygmY04PFIsNRNulF
         9mqVb6F8Oi/7kvb6xEDMwBvU/bXxdJUjKg16v59qtAJN//79046lyc+8ygyE8xDC/gx8
         KZMVw/bHc61fMXReIPOexS9oyVpaQFmGyt1HKkXkp1jH9+oMrqvtlfmGI+oaLtSx7BEa
         m7iA==
X-Forwarded-Encrypted: i=1; AL+hErFPUH/vxEtNcB7WBWUJiNHMMZhqRzQymiq05L85Zn70uxNiIzVkwvOeQ90LhrGqSksxcT6lIdzojaJ3@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYDPEnSDfcwLae3lPX9mLG/Zd8tln4SJ6sFUZRTZZCUBg08ms
	S7Z+VY/VdqBmhMfrYTSdrLbQEeoVg5zS0Ezc5ufq6W+ywRyuVLmf3AfTAaqQHh1/fYEangvJMUm
	T+XKvauTP/EAkSCvlgU0/1eddCsDbtYA=
X-Gm-Gg: AZFdTZfRW//T95iLGupJh4/WAx0FaQ5mjcxo06Frg70UzY0InDxx89+azW/mLi9nVBW
	gfKkOcl69BLxJ1EvKYYoPZ/RKtuIJ4xeo66o1+le/29sSfQBkuQyS/pZ9AtGUFa872lSukXRF/j
	ZyJtnIWVFwLKWklOwqSXgiF6UlsDtsw2YWNfwfz5LDwn/a8Fnlz1aJjZnLrKIWhTDej0WR8ozLd
	kUwQcyQprbVy4fUwjFNPqUmTadAtv58D2PykMCuILVPQItWMVULZ5Tr3MBOZ0a/qcHviR62Sp0y
	CbtLvxZ/WbUKVrMVu1RUxTowcgKAbyYM6DyYDAnMS5ByHMLQRR+Zl/7sH9Wrf4Fmx1VPk+jXUk5
	MHLELy6PEDDjuXn/jKs0/xiziz3NNL/A60SnhO3dENal7ojePZvRr8wVyEaR3/PrvA/Nks8SDtK
	P/T2ZdxIO9RC04pwiOaUpfSTQ3jQ290vhc5mZGwdNH
X-Received: by 2002:a17:907:da9:b0:c55:8fff:b92b with SMTP id
 a640c23a62f3a-c56a36eac08mr156262566b.37.1797520031972; Thu, 17 Dec 2026
 07:07:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <sashiko-outbox-270808@kernel.org>
In-Reply-To: <sashiko-outbox-270808@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 23:07:00 +0800
X-Gm-Features: Aa3M54pj5_ajj5RRh4VNKhb1y_KmAqDsT-cJgzApyrcYFxgRBBOHjx1dfW-XJCg
Message-ID: <CADOC9A-94K5wVyoo8OwY8YTg7H7p79d6+iW=hzX2ooFxi+KQFA@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> [Severity: Low]
> Should sc8886_vbus_get_voltage() clamp the DAC voltage to
> [SC8886_OTG_VOLT_MIN_UV, pdata->otg_low_max_uv] before adding
> SC8886_OTG_VOLT_OFFSET_UV?
>
> SC8886_OTG_VOLT_MASK spans 0 to 32.76 V, wider than the 3.00-19.52 V
> (SC8886) and 3.00-22.72 V (SC8886S) low-range limits.  If BQ25703_OTG_VOLT
> holds an out-of-range code from reset or firmware, this reports a value
> outside the regulator range and can trigger reprogramming during probe.
>

This matches what Weihong Guan observed on SC8886 hardware:
with OTG_VOLT = 0x0000 and the range bit clear, the getter reported
1.28 V. The datasheet says out-of-range DAC commands are ignored, so such
a code does not represent a valid output voltage.

Out-of-range values should return -ENOTRECOVERABLE instead, including the
0x00 reset value; regulator core then programs a valid voltage from the
DT constraints during probe.

Will fix in v4.

> [Severity: Low]
> Is this comment accurate about the intermediate voltage staying below the
> target?
>
> Setting SC8886_OTG_RANGE_LOW first drops the output to V_old - 1.28 V
> while BQ25703_OTG_VOLT still holds old_field.  Whenever V_old exceeds
> V_new + 1.28 V (e.g. 5.00 V to 3.00 V passes through 3.72 V), that
> intermediate voltage is above the target.
>
> The write order keeps the intermediate voltage below V_old to avoid
> overshooting rather than below the target; the commit message has the
> same wording.
>

Agreed, the comment was inaccurate. The write order still avoids the
+1.28 V step above the old or new voltage, but for the low range the
intermediate is V_old - 1.28 V, not necessarily below the target.
Will fix in v4.

Regards,
Jun
