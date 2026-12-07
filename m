Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630380;
	b=P/hqFUzOrhTbxjLDr1x7GnEcA5en4riHRC2dt1mQffE0iAvr8TUisGu7XZVVuwnRJlc6
	 xtTr1EZ8bi+8bYgpfIbedRfpd9zIrs4U9WMywlHONk65Bp19OXo7p497U50F+ibV04Ibz
	 KniMKE7dEZdJS7uKMFpjZAkirUflUuwDYvCa3Ir14gWA55aJqJDrRlJ4k6QSALdvb60/H
	 +utwGZINx08JkjBDACFQk4x8g9A2iS5jEA47hZlZWLg6cTAQKOikccgp3+UxjAHPwFr38
	 Yq4lfV0nSfrwoMOtPfiKkH7qWXXncKlTTHOBrkWEHsTB+xllRbXp3b63b5ZbiZqr9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
	b=kmtqK9EgtcIJEyxGweq7xvF76mSNj7BsBtQF61y3NDImA0wDOkAFSvKcs7Kyo1OVsUk0
	 vZ+ciRsDMXoF79jjKeXmZvNCmCmaA6kQdj0HQWyeKLGUBB11Dh41sp9RzoX2ybm/p8DkJ
	 V54MfkmbQWRtQVryv7lAHch3KT+LQQJU8bQuevFwpaQU894yBZByPaUcGhMQVwpa91Dag
	 O2w8vQWSGgumZQO/7lB+G7m/OVoXoBd3F4UWw5Ch/se2MrC07AWZfdFuvkji4E21pmxyX
	 0NA7lH2+dZEYUNxQPFGMDfp73293a8nqzb+5pHo8X/pQYGeGZGwLAP2BdpVgV7FsMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/4/jLdy";
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DEC606A339
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DEC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/4/jLdy
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so525404e87.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630378; x=1797235178; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=a/4/jLdyi3MXeqo7u3lG1JgzO4qk+8MnIbbXECYSPC1BOUAFjbytx6WtcLliGsbARS
         kyVpzpLxpDP3tVtFBjaXZ4Qu9gCJncRr7diKZM+2iITmLVP3qIvx3TcmdLyAcOTkGR3p
         RtzVjAA02/qhvqHccjc2DaUIfwKRrbKkiqbCmc7LuLbHEWAPNY0AwXoY51yDCvACJIZq
         9knPXCBUAscGcb58KjRc7oFfysZcjSLSqs0W1xHhLdumlPtSJiiDZmAd7n1p9J5CxfIf
         8gEQBeyMlGfvvlh3x1LJRs7bw8IlbXxTbcUlovijbsXqpsKPa9qpsrbJ2p5hs1Ek55NO
         rB3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630378; x=1797235178;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=AhgPaImjSEtrXVX05PPJs+t35BykmiUxFU5Qtvm9rdBwsXiFMof4fh+tinsY4C4rwv
         NeBN0CkuWLq+uqgSYxUaghy9JiGFWZ0vjxsbXYI5zCTza/vbptmNY/O+m9/vq0y3bmXi
         G8nZXRQ1f2pjNR6jcyJJDsdRwl9XXZcENoW0J907RKniEvPr9vYlKqNKKbCY3HLB5JhX
         tEYgwXU2NfNtFPMzkfDdganvyE9LIp7EeHFEJiNmHiDFM5594zy+tLMiyhZXdTmc5o3c
         4G/AYrVnAPF4edDh5n/pRYCM6yunJJmMvpHfe5a4ymI8BTHUVQF8iiWVP1LABaz4FhsP
         n26g==
X-Forwarded-Encrypted: i=1; AL+hErGKwfBkfU7y/htoIyJ6vsSelJzxwtXPfukw8Nu+i6jo1Ig5I6fm2bCKpK89GCmmUy6Gi40za0R3IUbk@vger.kernel.org
X-Gm-Message-State: AB4q+uHNzpNGZik224LL0BZNTDRW6LRfVlhc4NcwAv6r+byrZqfKCz4O
	0j8p1qqRoSDfQsthRikFmML8IKqtkZwtsfkCvUovf0VBluOPUmvJ0lif
X-Gm-Gg: AZFdTZfYV2s8aoHHjaAgNBmLNc6ZcyV52wt/wRAyNOSFVUVFmXiYP5vLt8cBcbmwT32
	BN3m8YqIba4Wv6wSJHrGclVahGiPaE3+uFvJ6stgLnx91oLyEdfnzHWe0fg3KNCH8xydTVe8L1u
	+2utNa+ZpefhgJJCyBV2dq+UZEcPuOWfPWxAhWUW0Zz60RodfT99oOYlIo4nAGYrRTmRILicOuZ
	ni5lvl3RumZ+9laY7rRg7pvMr1WugbPubqPBi1r7wAEFJz2Xlk797S0EoU9r8kzMiV/6XK0Vb1J
	tXn9pPgYy4QxynYtOQry13bD4uwedvmb78SAElGP4IJaPKGfMZYmLvEdMhDVxPfIVZBXy5un5m0
	nKH1hdctXGUA0ZakUTxIjhH6IflsobFldgp/gNaRBvfuaK4dGjYYCGh8iAsmtIFeBDjjN2BWtjJ
	rOY5l7EAEToV/vHpXNK8LNZq+KxraDKvp+8WBjYZ6qnt7Ts2qgsBptqp8UtsEUSymJ8VghjQJzQ
	sb64+XVdeNeS4OJ7WznCywkDB714yAte0tQXsdxSN9d+qOrW96Oa49S/+bS/7zB4YisPxr+TDgf
	tuSUqJLvJoK5Pia4ENpM3xORvfJiWMLTWwAbUwxFDeR0vYvo0nKyk8ez
X-Received: by 2002:a05:6512:1102:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c38617149fmr2258151e87.26.1796630378195;
        Sun, 06 Dec 2026 23:59:38 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa36ffsm2714748e87.70.2026.12.06.23.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:59:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH net-next v6 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
In-Reply-To: <sashiko-outbox-252482@kernel.org>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
 <sashiko-outbox-252482@kernel.org>
Date: Mon, 07 Dec 2026 10:59:19 +0300
Message-ID: <179663035968.6.14152098522832634192@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. v7 drops the firmware initialization sentence
from the binding and explains the preamble restriction. The CS7542
register description identifies a 16-bit MDC prescaler but no preamble
suppression control.

I kept clock-frequency disallowed. Its value would be a requested MDC
rate, and the driver currently keeps the existing prescaler. I verified
the APB clock source on Almond+, but have not established the prescaler
encoding well enough to implement a requested rate.

v7 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com/

