Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798261277;
	b=5CeBCwJ+dJXqHKA0y9TBHnRgDpe9RDv5bvj9zkwZghMf3qHBbuwKR8ZeJNvUNZe8MYWr
	 CoJ1G0zz0PaxdxM5M3NrgjqgecItw4GTTxvHyKh7pozzwMa6jWKzoN3NCDEBy4sIPgvbw
	 ShrPe8BPBuB5ZtqmfK0oOZuMRcepOhygQoOiMEUlCRTy40u65sTX6mlJ064Og/UqtFauE
	 0kf1Ott7DKnxi6lDo9ijGYhhP10ESZ0Ou1Z5YQ0ztXO32hew/r/AyJd2CN8kMAsfTvBsk
	 n40NS2D+C8qxfYLxLo7y/QR7uuilECyyjzjmNvLymdQHBx9L57gheTm1VcJHXYZGBgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
	b=w+R7uosFdf/N/3FIo8f/g72k/1C8klCxH+wXk7myC3t7bphWboixuyGlUmjQ1Jbtjpwq
	 cpAx/GNymh+QDqVPxtmnAq6tMuoEZIlczohYsBVAbBDRai5LroV7Ix12Z9vJTZNKNob7t
	 0y7o+Z6gxlwSRW+JjQCBK9tT6uoRz9Nzy4SskAwD61FcEb5NW11KedBFtfqfaWw99CiTt
	 767ZYehSYFfctr/dsQ70rXiEND8+AJZ11lEwUrQoin+bIUyZHow/o6Linag4++0Dafdzz
	 gT/sPZVGLOB7nKQNBFIk/5mJKv+dyJGCbL1kLf2bDaPvp5AzyjEO5FOcJ0/s0YThjiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P12xsWQt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.71
Received: from mail-lr2-f7.google.com (mail-lr2-f7.google.com [74.125.230.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BC6606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 05:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P12xsWQt
Received: by mail-lr2-f7.google.com with SMTP id 38308e7fff4ca-3c2e0a34d3cso21774501fa.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 21:01:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798261275; cv=none;
        d=google.com; s=arc-20260327;
        b=kVhXENcsbx8mTwhlC9DrkIwbkTqyuK9hn5NyWwdCHzvilePq7kqeJFbERDvBG+ZZ7i
         Iz1xKMtYvtoUQLBvg/MNhA63DItiNrtQF5eBAdAp3vJ7tXrdXhQjxllCcsqOAmpmVAKi
         Z7JHLlXczyWxCjoabjZEoTGuqesjgXe8Tv8PWRstckBpySYUu6qz9a9aBreBnakbo2eb
         7VsTI03WfXVU00wrfXBdoBuzHV3OmiYmkLgomnkMvDUK1LQtwEz2+iVj3nusKlByBcaG
         sMIcjUryv7VWNrWmWdCe3ryBeuYhSpYjZzIlSqlpd6EmIwtPnIgbC8kr95Esl1MAn56v
         ftow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        fh=h2FrYrYucySBi6N4Elu8XmtLpTNtZ89rHQXj5c5jzL8=;
        b=S03aK0t7zNdfdyhDwVBei2lD/nDPJyu3I/TxgDR3KiEbnJRNQZNFcClCrVe79zKBdz
         E6OMuBU4Ya0Em/nRb4/kjVr1sVteRrKEykJT0QLvB3Nr6VP3ez08DtAU0L4yAX8zvige
         zQosyXAInJfppNg5xfF2+LUttDYMUZk5ojC+H/0WzDM29Fd1XBpXU4V3HUb/AIPkSgMq
         nYpvJNtwCBCj5iRX9zugbJJUEL9netNAXD3dyK8EpzWgnpYati7eSPwTq39QfZCIu+Su
         1yV5EQHF1MbWq/O0O6dxXudsQqRAHOBdr7MnCA+wFdF4Fvv0HcFiF8EnTMc+UNZeExy/
         uA8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261275; x=1798866075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        b=P12xsWQtUSMPj2l9EUAJNMenk+HOyaB6LG4AGAUsALc6D30Ur36JpW1jIb9Vn0LqP2
         rpIb2gkpJt5JdbAwJJh0+W9PCZvt8PIb3hjR4XWQxgb4jaX7Tte1tOislYclbIZ8PX0O
         da7CK7yPZszs23JAStSrvLyWe6YotnS1l8Ei+EglYRkgle/RaAz8VSmBgl+GDbpGRR/6
         wIfl/4ehVt9cblKSS1iza4bXIsatwiK4qFhiDQlEZp3c0bT63V9c/LDrIzOhKm4mla88
         YRFaarPEMkWENa6Jm2HKYcMpjsLvdfZPDsmb0SQKVRDn1OjR3cg3Gt7k+xx6ZycqmGeE
         FIFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261275; x=1798866075;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=beKecRjzaqLv9dvAsrT/6NVWWjkcJdjWWeg+/1Cfx1s=;
        b=ON1mhZ9Vy7jskOuaQ/c3mqJqhhxJC7S/WCyzPTVQh9caA4KqTYqqV8Wh0CuPCNlinE
         bqL31GOr0YXqxcDVVx32MZJEnBr0RzSTS4tHTFewixBwC4imJKViGWwchg2oqMCWPYms
         vvE9YhhGSscjR4NHYr7Wvs6wCjxOeJ1WIzm8v5Q6ehpDEWmm26Cps9OThjbseXuTPD1c
         bYdook1xN+p/D6o+t4bMu+9acoLUC94SAd+E/3/UiBkVWnNtaxt5GKBCdqi8D/g09y3W
         9J/qYCsVTGaLbysyKYwW0mudN3L2/J4tfCxRQeTK9xlmI7NkCwxRQbhmDxgCCmZk9grQ
         1Usg==
X-Forwarded-Encrypted: i=1; AL+hErGnsnC8j0utwKLV/JgFZLte6PmX9ensVZDHROD1cmqAWQfvXHil4NXAsP4j5UchJIqX5utgceYEsDd5@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNo+MhHpsJa1Ptz26SmyLijeRz+8DrkjeWNhcyfo/tZu2mtww
	e5685vJcxkp0VD9SHcie9s5ABNlx7XVvYJCmbJ9SretTDtuq+lf5aX23j7M8a24b6vliwemLzVB
	MNKG2UIBS0+y/mcPuqdTNQd41J5t6CmWP3etCgVMzKaE8
X-Gm-Gg: AZFdTZc1Ya2aOYdLzDNp/5bPLJGADFLC3reBKH7wvbEUjElWlnqE1SkOYeGmv1g3Zmv
	MAKQ4P8VADlCqpL6WLSPbpYZP/Eix0+dqnB3bPEz1TIeCDUUSVpZv0PtM2l9TXxeUSFysd9w+KA
	TGq1RrMkkbQb5dShykF3EmmKpzNLYgoWw0pSeZrSJq4wXX5ynPIqrCGyZDXuzvnlZS2japbqj9V
	7KZ5/Gjn/iGIyM4ACBs6NqBD5Wc3cIjB1Cianfl/SkQEdXBDn29QFKvSuljH2FjrjNiA89MLBFb
	4zDPFLEk53e2mr5PnpFZ7/eqvto96EBI4nmR9Nq967q7vrWpByiR+1dAObPggbGGDgQWunj564J
	4MrLmMNRoqjQo74w9I1ydv0aGn/S4qVcXolnZo5lX8XbuXYMMawu8lMj52Xu5OjeBrA2E2No+5o
	s1xpW3qdt5RbslFSu/3Lz8CJ/X5W+Fjx/i8GSnv3RME7gBypW4TvJGGaKJQi+ktb4EoG/j7SU=
X-Received: by 2002:a05:6512:696:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c5a3d2cf82mr3365380e87.60.1798261274418; Fri, 25 Dec 2026
 21:01:14 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:01:14 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:01:14 -0600
X-Gm-Features: Aa3M54plVO5TJVEp4yTwASSfmk0a0mlNETD5IZVDihQmuekmXID3CoBmyWxhuCQ
Message-ID: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
Subject: [PATCH] MAINTAINERS: fix stale DT binding path for MEGACHIPS STDPXXXX-GE-B850V3-FW
To: Peter Senna Tschudin <peter.senna@gmail.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Martyn Welch <martyn.welch@collabora.co.uk>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The binding was converted to YAML in commit 74459b0dacce ("dt-bindings:
display: bridge: convert megachips-stdpxxxx-ge-b850v3-fw.txt to yaml"),
but the MAINTAINERS entry still lists the removed .txt file. Update it
to the current .yaml path.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..007805c71f0a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17439,7 +17439,7 @@ M:	Peter Senna Tschudin <peter.senna@gmail.com>
 M:	Ian Ray <ian.ray@gehealthcare.com>
 M:	Martyn Welch <martyn.welch@collabora.co.uk>
 S:	Maintained
-F:	Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
+F:	Documentation/devicetree/bindings/display/bridge/megachips,stdp2690-ge-b850v3-fw.yaml
 F:	drivers/gpu/drm/bridge/megachips-stdpxxxx-ge-b850v3-fw.c

 MEGARAID SCSI/SAS DRIVERS
-- 
2.56.1
