Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486377;
	b=17UYGq7bq46BE7aKIpM4AVw37lf06sMYHHwzhTyHmH//RlH025SiKP7SO+BI4y0pL8cR
	 1ACQZfnttSW7rv4ySJjNeDF6iRjYmEF80EEbDYsn0hQom70XaOTvR6g0BWTwp4aFZz+DB
	 m/4Ya+jTB9aUMxQAYLQR0ImBFpNFKq91q9rYdD+D4hxjfq/JORMs2EkCupfU1M5qF69XV
	 pBEzAUPgLr2WKycu68/I7v4i/CYjh/afTDl+dZYTFNYtICYoKMrGkeRggbQjeca9dUUqD
	 A6Snp06FxQuA46wxVEKTc9f4vnFtiGKBWiRwtANgmF/JU82BbaaI2XkPCbIC0BDDJ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
	b=uFd2Q0YRonhFg2AKlJr9qQUZet0RNma9o0mY+8UHrF8WsDMUOWuztY/5Z2DbTnVXaxmn
	 bfeJj4/84KKR7Ln/2vjn6gg8YtCLSB0KCO9mvaghx4Na1ghbWp5XxoNXm3KqMqlqlbrDW
	 zZnoDqYHUHqgl6+xo3NMHNjaBWtNvJkveV/8F9T41ZAEVVHBMuxpKcpiGluA9ZCBdoFaw
	 hzzMhb9aderS8SSyFUrh7K+wc5LwLoEMduwZVTH772LGsQsEjwov7fWl7NOo1jpMdQhJP
	 OfH9iFvcrv1w+arQMu/yq6oFWMZw0Dir+I8Ms/6KfcBntSY68yh9iUXSHDzg6BT2fWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oMQLFxXX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001DF606A685
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oMQLFxXX
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b9149a795dso47975657b3.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
        d=google.com; s=arc-20260327;
        b=CTehVcQpjqvgKxPTM0z7MNoANZ7FuZkzGZX8LRH36p8bGe+uIhXXjEDBnFDrKEehLn
         VpmXHS9/cxlfwC5L7AQf1qHvCWrbBNHIWXz3eKVe60I/3x3gj3W/k5mwimcf4z1ghwCq
         pofvgyDZN1Vv7+ufR1AHJxsdQv3WVt2DuSnZDe6+w8VSHHxdti1OetfikiXtcs2ZLoDz
         +m0HH8wSmalFilj4IvWWBVP7Ys+eDgDOPINqKaNECCASDtS32e1aVM+ABLX7EvFNi48r
         DyvwpeoztRWZb+SXOIpy3CtWSoI2C6dqL5GV8pfAePgysHlWybJ/D5d6ktKMjCeYKfWg
         MIrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        fh=Mc28UtFfByoxh2xDww3xIq0jXs2TsU0uLCJ1ZdVuz6Q=;
        b=ZcASFR8V1C4TdNiHPtNKBCylmPuENhwoc7Q1gYE9pqC42hIRGuF00u5q3xPbeLeRzC
         PEi0ehuLJNlY4Uh5RBoRJ2zWrw0ul8qZvfcj/DKEDL67FN6uW/TUK1y78gS2wMHj51S6
         8zI5snxgt/hHEpbYbPvskS2uS3pRxoWlJbNJ5Lhow7Dypq8D6S0q5E4P1kYSuWwTZWtp
         4UTsDN6/kLmyBrZEYEBTj4uWVMYmIfgFVD5KNcXkWyzCS2BACUVYib3Gp6+5iCA/Qo4R
         mnt/Tr5fJGHwfMNw8vl1X78e10VJ9yGYf6BfJjBbZtNDJ+lyR81V7B5HjiTFYhv2a41L
         hYGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486376; x=1799091176; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=oMQLFxXXc9xzLYMp21uzxsyQIHi91w3gsbL5OvzJFPEsNycG9K4al88INP6yY6CabC
         IG6NydzxE8Q+THB5nhZlsjzsT3DXRyFGBqi732rJefcshhSguzV+Sjcl16Aze/FNbHhw
         7Hx32RvI+JYbEBwNzizDVcfK4L8yVIZl8R4gwZ5RUJ2+ANY8AOcy8YmT4Om/5USG6JSx
         DLC98ITbFcVZtR5wydsVjPIkXOLma2XsEmpVEzV0oRHXSjcjqw+IFLI50qYxbKQioa1U
         Khy8BTA583ZZMIq+D5Za6N1BsMjlu6fguwtMW2cG8/XcP99ktjct1O+4nKzwfIeiFHsX
         APqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486376; x=1799091176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=I1SJRS79NDylprO//gMlFfYSOoFgdVDExtK4rqv1zvIpt5O7byleVd04yLnUDdw5JH
         OO5a+ZW7bQNDvgRfi86x22jbdXipfN57R29tQ6aisV71FxEpvVW5OQE7HNcbYlHi32Ts
         QUALPN7WT38XerFk6LGSXr33x1zmXJSbPGbP0Uc3Tf8upkjB/TeWqeRTSsVxJ6ppRMEc
         SZRcx8I4AJsMXxKdKl979eDheqADiaNAhv+9a93lOCZfTHs/WFqebnQVlGVUA0r2UKFS
         F5sa3nWMVY3wecGISFO1nncSBb0HjV78NtLFTn7RYTkmVMz3zdWKVwFcKHIK3Djjex7t
         Gjng==
X-Forwarded-Encrypted: i=1; AL+hErH6cEboXOOR7HcBnXmO+lWowcoo6LWbkT1cBn7CRmX1b1jOIUAKTWg4iuhW3n9VEO1gYPsRbnGvVk9l@vger.kernel.org
X-Gm-Message-State: AB4q+uFyy58F2ju1svZt40a+LYwgXEb96Nn7gOJ6MJ7f+k9n9ZIj8Y5q
	GQoYDubXIjcKimXGKck5TQYbVveyOSfLwv5JEHAwi+jyujJ3T9q5sEnZlZLHjYBGAnBPzUoyt3o
	2dq1jKr5DedUY+EycNU06CFxKngsXNfi2q9cA2r8cpg==
X-Gm-Gg: AZFdTZeqaBT/fKQVvNj6Z9ckJCTorf2IMNroXaYSWtxV7AzW9+umitYPqJmv8au1z8A
	5Tmp6qHJQCCC2jDwuvZ7TOmDRcJTe+TelE4VXXqLECNEs4EORHRyfXM9pNIenXQsTrrsR5DJM7+
	T5BGneJ9nhWjKCqpcN4cto++9jMrNeLmvgXTUffmyhVWai+NFPm94DTXoiqmqEM1iSMuMc2thl6
	5FRq9DBRVwtVj01QYYyg3wml2RqMRJVAyjT7as0+5ls1hzJumfpkNExNpfJoAtOX0UcWLls+9C3
	JbbBIZtzaejiiPOpNOGVmTlb0zZpJTbZ+8ebivgqQQFrVorr+0iQI1mFv+/5Ey3dpLCvCP5IN8F
	/Ri9RepS0tc2GWS1CbpGHQUA5y1mxh0wTHnAk8LoKKIDY0ydy3FhjyJj3aes3iv0zcCm172m+R0
	HJANNQAKTjzfKg6Is=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!
