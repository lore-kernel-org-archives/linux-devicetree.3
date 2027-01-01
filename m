Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798766974;
	b=nuNGEz8+LkBfz76b/03+o4eYBa2tZ1yDaHWcziWbF4te8ndV9O13egccWvFVsQbLz40O
	 p2rIKkFj681mcRJ0zTcSoVdIxzTneF/zfuh/Y9oKHBxR/5lDaLwM6i4Ie5G7HS1SUnDH+
	 h4ngOEi4qOvkLZ7lhyOzEc1CvJjewAO3WkSGrXphfrwDACdpGdlU7kiAqz9pwtqCA7sKK
	 wNy1TiKS+YnpKlVTn4q3UqsVMfAJJ9JwuQE7UIaJYYNgiM3VINc2QHiqzh/cSHh2ymUU1
	 UEiuHUFRRJSyhu5QR04Gn9UJ3IdrlTMpMXPb5Gx0pBf+Z7dGq1ruzDAXMaXrDS0i5IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
	b=dj+HSxY1iu2uLTexc29TOlPbTKH1l23CiiSrjGkb/Uk44k5sGYof1VafQMg8wMLoHrzd
	 qAco/DqMj0JJW2i68FixRN3NbUoiduzsufDWIPj4LTjcV477pM9Fm7gaOj/3kHrnIgJHK
	 00O7C5FQKJb5AXSGcTjAfIG7fRgVpyPgn0um4bvpSY0xI4hjy0oAPK9XkAlAUwprtb4vW
	 JPXDj2etThKP4vSsCUM/Ci1diTpMQ6duhZCf9tk3Gwp0GtNSoJ/iZXNI5RfGKK0BvAqZb
	 Yy7Yud0bafaSSBYbMuTBtdhwTFuHR22lAeVWwL7t7vceWsGSVgD2v8c+EhZxFu5+63A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnw8GX06;
	arc=fail smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CFD606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 01:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CFD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnw8GX06
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c9992c6956so36645561fa.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798766972; cv=none;
        d=google.com; s=arc-20260327;
        b=YrnvOeTiy9Bblk7Uk5+T+Rs3zGr+14UjadbnuMpBhHPiaIurJavI0Be80SUYmCD7xk
         9iqoVQ88Uqs0U/BqF0eGgu1r+9B9QRVeHB7C4Jo6uS1+bnDdlXKau0D2EBuHqjf7RuBp
         XuLO9rWEIqmGkZ4Va105IXD5AEHDPCK8WsvSZnyOe/Nu7pH1bcZLwgupz3lvoi8o/nvo
         oAThDbE1vPzf0Zu3Yp5h+tMcYxsbH7shleg7pdNAut33JcpoP2cLYz8whIqQRfbH/RBZ
         0TvjHaV5ejl/8ugdACXPzp/ZIT14UaidNpwG2xIN/B6rOY7JXjhn+8MMRBwo3wqNL2xe
         Iu+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        fh=j5bFTDLFUw6njhmelgkQFmRaECAKCHqvlgwuc/3zPkk=;
        b=DNwKoiJZ5vSs0Wq5OMwE4RjnfarxovW0Gl9LkV2aN+SLJ2x95B1LZxVfDmIXwjzym7
         Ug0ZOnbGQJmLHbg2uO4FwhDBJBhVBLfp50jRdGq3RtT3HxtLXFpiGHIOJqzBBqQCi0+P
         FDgeH2+89+mz5Fr31lZjStmT8N7FeP0h6vulMd12kJPegEqj7O2UcaegktupE5z3r4Xn
         JP+qmJu1oMSN83tKabsow48PVRAV2KZlEgyNghHn7Dtl6zpxHsqytTEfZjoEoi1ncoYf
         Sf/rWq5VvS7xGmqilYlqg1z1NPxwYkhzuAnCVb4/dWr4h1GHWgvO8+10pAKXZ3XstZFq
         soAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766972; x=1799371772; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        b=Fnw8GX06y5DkGBK0jAkqqsJzxFEB96W65bW4W3mXNcTYy1k2yxFLzsYgEf+pL7LvFu
         7/HJIR2lixrZoNE61wboPP1ZpejwS8SzECIq5DrFCfdN8CDDLUzKSWKB/kbR5XEYWTt9
         IH+AmSZJL9fFDMqDmQTGrDfFj4geST7yXRTSiFbiUN/yCfkTXOPUHkFrpUAk1dxCWSQP
         W8fHqpRSUZ7kMjRqXqN30v4D/hLzjPEapqEtz4uvm5+8hi3xGJVd6QiDLhhNsQY44P/d
         sFf3edvs2wXOnc+cvAqg181AzwDHW/D1TgSHOrPTzfw1C2o3ml63mAl/8PMoxnk94Bmn
         wnuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766972; x=1799371772;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SI73hJqZjcb26TkXuO19sFR5AA9byAvXuywD6yWonTo=;
        b=0icVU+7R7IlSbdyTbN0U47siHKDEce5KdzA+jr4nEA7fOr6LRnquGysrLvzGEGI1I6
         wyGm94oC/TVln/ZqZgPhR5StBG4/J5Ah25IWK7zk5cv+Tjcm1beVqoUFI4O8V5o6MxtF
         dxWjqNQogiPgpOE7nil5n1WSJW+xvfmfwzk3Kwtg+TD4x9E3YcP3R6CfVawhoH3gkcO1
         0tgwwgdOEpPDcNWsmEDuSnwfSdkFd43xPzrN+hToBnrRarq9lduWQuY2dYbdcQiqKymL
         E+1q/hFjLf5ckTtAdOfW/uXYU5QNfKxzt5CWZ2CQU+pbPqcLuOUn5N78wlXnSYN/rgrD
         NaEA==
X-Forwarded-Encrypted: i=1; AL+hErEwg85Ju/oCEJdHk7Yg0Eq+iR1N3BbV3MDBYtggopF93Clg20LMzovWG92VTJQML+Mni34X2aUsWmJ7@vger.kernel.org
X-Gm-Message-State: AB4q+uGNFbzMU6w3SCjE4Kv5GxzXzyxkpCuR0EPpzmUWlKII04er1m6G
	Fcw9dOFqmzJ1cBdhT6+fIT4y8BW84YETUxkqtM1wi+Vaei7vI/xLqy64gicOZ2LLiy1j6DrlfHh
	BGD0Ruc6dAm16m5CBCftPQIYTjUZ48Gg=
X-Gm-Gg: AZFdTZc1Y/pbziCfZXhot9+GQ3rJtOY053ri41te+LEP8y7AgidOPtFuygKY2uuTj4p
	uY6jgwnu58scqCMV6FNNQCbE7dCZmJaTYBVK84EJQmAM+vZ1cNLcZISFT7AkKelHdp4Gug9Ick4
	hgsioO42gXWggIaYBp1NcNWMWEXpgjcy/oOq0gzw+bdjh74580y/doJWBK0CAr0LeAiTyk+kCrU
	dv9tOsB0hFRXhz8ywFP2x5wdgMd21UJrCPKqhdFqSxubEGZNxBkkOei/wUo7xdaLSaOGWKzsl2h
	Hu1rcvZ6a4cHpu/EuYUMpEWQAcSIyoU9zgafGf9yOtZtXSZfGEJEXZmwjtinqUw0RBFaY8w/FNO
	qbaHV9mYH5cMdkEvq9EKs9FHB+CmbqEQzxy24cotH8wcdXl4XrzsHXlBK7RElefBPxugIWT5pVX
	0ATVFuCMi4Ts49cOEcNi+PzPk5TMB78MNr5TNVLgDx5QSS8Uk/xhk5XQidhEaCtA==
X-Received: by 2002:a2e:be9c:0:b0:3b0:2b04:e3ef with SMTP id
 38308e7fff4ca-3c24ecf50d2mr55385181fa.0.1798766972291; Thu, 31 Dec 2026
 17:29:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com> <20261231173744.4719672c@jic23-hlaptop>
In-Reply-To: <20261231173744.4719672c@jic23-hlaptop>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Fri, 1 Jan 2027 09:29:19 +0800
X-Gm-Features: Aa3M54pZGHBpc8wGVAOAwrS1-WUNjlgzxkcaIAVbK1jQZvxQgh4vhsHxkM99Bh8
Message-ID: <CAHp7He6S0qwV6OfAej95x2fw9AWGx7ZEdLtHczad7Ej0YqDZBw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: Jonathan Cameron <jic23@kernel.org>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

Thanks for the review!

> A couple of trivial things given you'll be doing a v3 for those headers
> Joshua spotted.

I'll add the missing headers Joshua pointed out and use unsigned int
for the register values as suggested by Sashiko in v3.

> Inconsistent spacing. I don't mind if you have a line here of not but
> you don't on the one above and you do here. Pick one or the other.

I'll remove the extra blank lines for consistency.

> I'd do that unconditionally.  It adds a trivial sleep on error and who
> knows where the error occurred it might need it anyway!

That makes sense. I'll make the delay unconditional.

Best regards,
Zhang Zichun
