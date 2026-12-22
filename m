Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915137;
	b=a13fUvStW8Vu+uvnbehq/exZXjYnGZh488ul15o5uw/b8Gp7UwNl1+/l6uLmgB9P5a/j
	 ypZChaHa1YSGfVnsVCy9DnyDXeWAjtyliylEC062bzyZRhVhRMsTzxusQcc+99h1k0GUQ
	 +JURvxwYAhfYZo/WuFFcUJ+D8er//HwFM/U73KjEg6//114t9McaSr/1fN8Xf7u6tQH3x
	 6aZ57/X1ad4fZMYMQyIi7JVQEmxWwP9/hrPecIW2gzA1ah2AgOj1l38/rEunXOdYtbECu
	 us7ygwRF8hRHmc1W1qKerHehhpEU8Y0OZH3sh/81bJ2JWF8o3GEaJRnB6O5NCMI7kDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
	b=XNtwQ4vBeHbLUSSLph5jKT03meGhRRUw9w9PKH4rg4KzDw1HdeWhDLGVoS7K7+RnGW6Z
	 W2aYqu7asi017YBo670Z4ewxKjJpFpCTKzD7z03Pt+MYukxaNj6VbfsbT2SIlpohthxCl
	 uur/fBQ1FwfIFscrRWaKfjjxNwYFbHBMX+zC17GTTgAhvFlvgbyyJ4x6sxiSisoSISj7W
	 DUlZC7URlAmM3Xw3fHBAr60YYpQRQwCVpHIzTbfmEvKFyc4dPH2vWPlOH+EC43QFEdy8D
	 n6GTsQ8SpPR9Jmj6CwHacuXPo4OyV/N0fDl145OgPH1d5JrnRm8Uib61na6h4u7THew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACBC606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACBC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so483905a12.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:52:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915135; cv=none;
        d=google.com; s=arc-20260327;
        b=HnQvJa05FQ9DOe3rRua5KOcKxtqsfQJulgfqjRDbPz+iIb/+dbpSuhhdbP0CCyv1uR
         tNUM+rhDLUjpBER4wSPlMWsBIwC5QJ9xw1+9I7bvO6cLISec1i/3b/qf1RGsJwWCt8x3
         59xTzU1AT1CXvxs9EdX+U9vgXLxl1+mqUO6+y3Li3TljVKxVc0YQh2d4+IdFNAx5Lrzh
         PQ5afIYhPF+Yf6x0Aja1kabnW3KnhduD1w8baCKRfNVk26yqxJsmaGiMSjyV6g0KcHfD
         lFC5lTGpzOsnmhoI1MRhawEJpG+IVlKNBXJ1so9cR4QRhD6wCxuB11tWljK0eMey1Xxa
         L1QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        fh=LrK2cMRcolMUhTVXi8vrfVvym9qA2A0aUxjpJgGHv50=;
        b=j28sYYLMptJYA73Xp9TZ2g0xmUaaX9jZBW8No+DwpUFzKerUy+Mjvn4yduTqK2LDZh
         yw5FnHK/3GcOynCMeiI5chcV+tNC1eOg4zaQLXNcH5l25sWtLyqpMXig+AwfOqMYGc13
         lh9+IPBxkitGnrKziRf/5TkhsgDCCmsxXYXtvRbLAO2TW/Q0JX6y7nXoF3cVwlWVkbIN
         Hs9J7slAK1TN86Ip90lrREtroCYsDPaYkx0qyA9bOEm7+R35rQNYcqGiGzmdMKGkFMPx
         XEdq7Xh2GxLW71PW3iSk1LvHDfITmYW89OaS5neGmWutNFNDsYfLYdGrNKFiZ8ipvf7K
         dcyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915135; x=1798519935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=z8an1zqdfuFEPTWxoYk0/I1OMGNOneKVTBo8twoaRkZ3JcWNcAO7uJEYqmrn+w/xhO
         a9bamtQON9lYpIAMTqs39NlPl1iA8iG4LKI6evHDf3qF8P/Y+ha7bs0VfgUV1/i+610M
         9Ete+LrnOPsfsR1JYhiL9J04jyoXvFR5Ej8yDa7eny3EZLq90JrHfarOaly6gTjGqdK4
         zo5jd1LpIWHthixlCHaP9gIl9tFIBn8FyT0GjwKOPH/MQw/0Iwze6cgTXfGng9cBDBoP
         u+hvU3n+1vPDkbddvxMjfIiN20gMai/oM8JC1wFg5FqOZ6FecVSwlUqfcihe9K4Lx6BE
         w3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915135; x=1798519935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=TiZBm6P57m1I1nagJPlCAGq8VN7WFEkSxGDW0hu6oaC5w39HDCznovuYb+Cz5aXYO0
         1X1ZeK1nkRDCiJM1SDhCLvf6l/lOmGbQ28Ia00r+CFX/nEuT40WgdREuzYH7U/HkeAK9
         G7UD3oHmJUbXwealLXwU0cMChxUXH4XMEuH9jdTfdEZTbnVTNT9HaO+EL9E2wVWd+dzu
         8L2MEMtFClZP1mKkmbhxF808GHnpJaDWgiiIyPyd7lkGGEzbDvd09/9gsz/CVc9Xq1PG
         rJgbifIzn2xyQdJ055IasT3SFhCyNxqC+21Hm3OvNE435lFFkSTqiBVBgk3/M/sH9x2A
         rfsw==
X-Forwarded-Encrypted: i=1; AL+hErG7U5INutu1LEWq6wUj4l1qQOgpT/tJA3+dZXHPzyfl053tQbgkpWKK2/GPTQLtQcZ82Kg4LwyecWP/@vger.kernel.org
X-Gm-Message-State: AB4q+uEe9nT/sLX6T2GjKrvFFGPKDsdtzeckTZzy2wrxIzix+yeQrodp
	h8aQRc2BZt4VjPZetngTkb6p83JCz3XCR2zg+8AXCOWD8/pALPjEQtVNdNNLdrheLtb9D88KGCF
	kbcs3Lx0EY+qU1ScnWHCEy3+caMI4vW4=
X-Gm-Gg: AZFdTZcQI8e3ytX5Y6CtFm6RDJZW0oCzMp9NAvfFk5Ez8xrTTYvCGKVKSVNbwg85Wvl
	J0hqfhXuONs1p/t2HJ2XW2EXaFqD/UGRiGCUzCUdaEMA5Z+e5RZkKB5UpASKbPEbwy0vZTwp4kg
	Fy9QwYs7o/CKanzDZiAZ2HY03Ptwqt7Dx/P9XXx1nzAs8Z4v+MF+w/Emrlock9T9KqnNckH2Gp3
	Uzn0UPt+Xl5QQcJXMcTGJ/J8gpdwhH1KyJVqz0PeqQ7k/fGAcMdXF2c/JHz02KQZd0mE02Ws9u0
	XQWhs7xwKItF3pIrONioEbnU2wMhgFbH6NJ3gXAqfW2VzMoFlktKCDpgEzl9S99rvnTZYfK1Ziy
	KzWQ36L+mRp4t6zaCX8uUEMB4uP+uB3jBe8yOE3BchnjWPgAWr/OC8RKnwnD6di5ghgCpHI1TvQ
	YD9MltZWbeVUfiqlJ1p+8v5QvmOqlibE/f1Vg5PiUHrNpJlPFiLwrFN/V+EpQ2c4y3SrnvgCbMU
	a/vWlQrhqXuvPq/0RHd67ycTq4X24QhV6KA1y2lrBixHNcgL8MRZtT9ko9qmh3zeCxm5E8Xxoh2
	qqWnBrz6HZobreTlPLc8kFKhlQM=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6d30083c55amr407575a12.40.1797915134960; Mon, 21 Dec 2026
 20:52:14 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:14 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:52:14 -0800
X-Gm-Features: Aa3M54qEARq-S_GsbLB95anEvIJjfaD-KXSdYQnZp1pxWk6FvgmIn743cEcTRUM
Message-ID: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Subject: [PATCH 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The charger firmware on OnePlus/OPLUS SM8550 boards requires the AP to
set vendor USB properties 17 (OTG AP enable) and 24 (VBUS regulator
enable) before OTG host mode works.

Property 17 is set when the charger service comes up. Property 24 follows
the charger firmware's BC_OTG_ENABLE/BC_OTG_DISABLE notifications, and
its last requested state is replayed after service_up so an early
notification is not lost.

The requirement was verified on a OnePlus 11 (SM8550, salami): after the
AP sets properties 17 and 24 and the port is in host mode, a USB mass
storage device (058f:6387) enumerates; without the VBUS property, UCSI
reports host/source but no device enumerates.

The sequence is board-specific, so the first patch documents a boolean
qcom,oplus-otg-properties property on the pmic-glink device and the
second patch implements the quirk in qcom_battmgr. Boards that do not
declare the property are unaffected.

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  6 ++
 drivers/power/supply/qcom_battmgr.c           | 94 ++++++++++++++++++-
 2 files changed, 98 insertions(+), 2 deletions(-)

-- 
2.56.1
