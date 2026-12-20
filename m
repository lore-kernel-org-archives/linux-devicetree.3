Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783300;
	b=gOSYmtApRrhRp6HvKkuRft82/gs3hkyhrC+zLS2IZLMg4QiT/5//8P874BDG15cJaxXU
	 0ZeHxQi43olid8RFgFKYkyyRgPyhbqRJONjZJ5MDUtAV2vp13S5zxSxxzAic0bRR6f3LN
	 jBRHTgnjL5aQKLQade3UNxRJclaj9yb23FfaLBiKcp0mfqLZKy9PwZyO0Pa9ygEbK1Yky
	 1UAksZop2+SH7G+L8wLGW95julhnvgLFpk0Aogf3oUyy1CE/gJ4DWPu53isj0QVGLhrKs
	 p//F6HLJUVA1+P9rFqAPSTwmDhw2CTKXhkGRgEzjj1YLcXI8tWF70z6B+yJpXZkewQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
	b=t61zDK9BDiQSd47cMQRJFM62vxhFSo8cqze9tZja6UGx688sMJnXjo6IHPRAWL9TkhMI
	 pum/GMt5pw6Vs21phNgpLftWiAn2M2GGWpaDCPASv/POwqpYxE5Mfg1qk7pl9f3ywVaUP
	 4ilWZGCVUr+3YWbCwpexTGG9W2J56o0fWNEZrQK/GXekrPZ3jrNXwHbfFvCuGPL3yUVRs
	 EcNoJktYl4ZSy3cY04qtuH6KFmXoUYXH0xL25QqCL44Yu27Pjh9Iy6+ZkhqffpGaIeqXU
	 DDH6rjIqjrj9AoD8Db3lnFnmuaP355ZFTXeUarHVLag1PpqKuf04n4Z3YRq0y+fr7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AA5606A334
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50AA5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw0zn037
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso1539985e9.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783298; x=1798388098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=zw0zn037aP/3yNrCgyhg1F02l1XX29ua5pegat7wwVYZRo4k0dt2ngY0kFhNICsRc6
         jUYGnQwGVFfPuhRMjdBeuxOfhrsXcVbl+PDJgXQiM+ryHEk2iGexWLHWrWAAMYt9+c+f
         uXtguLdI9gz8tbElqPARpyXmNNmdydCb3EZ7MQv7A9qYcRtW81YOyqoGFmVWltAsA+8p
         HZJllQohqoILWAqXaJpLDVS4/ebE3BgJ643jbUc2Keu0tazjKvzk21h3XtLbwQH84/G6
         UIlSQDyAaWjtE9jKPhMNIpbsBv+CoWlZshxxzlRu00EyXT8k4HQTwyuNnj4OmFgCrEJm
         2qow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783298; x=1798388098;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjneyDj55aXLV/dGiq00lxl3xJRX/TDIsXhHo+ms/Lc=;
        b=pyIFmvC7PVJ9vpWNzMLK3mXjqx4KpUN/kYmyH+OO+eYswYbc7e0L525r7C5QhhVrLt
         X3mvgZ9yQPcQK0ipaMvH+LkHV5bVWMas/H/bG9jb1OMmS9nY/bLYYPw4aXgUj6MrR7ux
         PFNA3QP8AL6flCzdWoVEFFPxYIZAXTbSDB+628tT70Lb7mvVAw7tNuPR2NXno44bNp4o
         92BjnxlrRjCCOYB2JB4rziwqDJZWauxO3+fF8sJtllrs9DJl7DEDhHPSJdXIcpVVjyLx
         3BDP7EgECwEatFYBUnjJjAVTiyqp6dAZhJyfzRT73uyfMV+TnKLsiI9YKuNRNXG8sw9N
         KK2A==
X-Forwarded-Encrypted: i=1; AL+hErEUBBIm2eg5ksFPSSe7bjI7Sdclh6DZg9iDKvvPRdqcUpy/lKGvHv0bUtxOUdteJFaHWsp1KMqNpvTG@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Pfor8+BIIuocg8uzCWcAfneqvhwFiwzHCp37ZVRqTDMXlbbX
	csyVkIRdkxoA4Qd8tN8g/irKgOyJ1ccKV8oqbylOqPzp63F1CZ1hUAiRenvjTn2Q
X-Gm-Gg: AZFdTZdG6pY5y5wNfMQup22cpZOvBMaO3uJ1UQjbltBr03B8I1RJbNLXCKrrZlsqzSu
	F1HZi4B2DakfWwepEjXcWZC1rRhD1dWdSoiptHZPxfIGBDvmJyOGa/nG7JqJyQ832aS5Rf7SO+q
	Y0pmPKnyr4FkqPQ9PKATdeIeanxwZVQyB1SACCDXnmRFrKk7ZBVTVBJT1adNnDME25/6VbTBds/
	1SPIx5uYvtwey3YKqv3ckWFPtzDynjWXSFbrP65N+nyVn35eZSSlNcbNEURmH8aMI5tCKYOuVei
	jLIYhXwM7BpIt6wsWD47nbMHZ9CaX8JImSxKuqrGteOxLwhKAriFDxsG3fFhx0gJbbuz8Wqcq/h
	jB9Sx9DL4f8pUalSM+BoJhToAzzQzWnqwHOoDxjp7Nl6mygn7vDDQWSvK7oh+5/ufkmPCvNIw/R
	NGXMLF/STfIumSC+Y+5os4RuWZlX84WI7f2fYVKaPiwssWLXeLwM/eAo1UrNHixcKIvP/KF8H3Y
	79F6dZxHIbTNqMKf5TmeQBXxWIOgcUvtg/xoF1PsNMxiMeg1rZ2kfYob4MyQ+1m6/DW0xXX+OoC
	94Z1gJDYAXHhfS7vbrEZqkgCX4mCc//CneH5PZHiUnm2p7JOmM2S/jW5uUelVOuivNE7sjPyOOY
	4tzRJ8bixhSoc+RZQLTdpvysobajVAqBzLXk=
X-Received: by 2002:a05:600c:2e49:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bdb2535cb0mr53567005e9.1.1797783298359;
        Sun, 20 Dec 2026 08:14:58 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm121508135e9.4.2026.12.20.08.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:14:57 -0800 (PST)
Message-ID: <9ab70215-0242-48bf-a8ad-d4781bcca28b@gmail.com>
Date: Sun, 20 Dec 2026 18:14:56 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): the domains register, CX
carries the GCC GDSCs, and ADSP (LCX/LMX), CDSP (CX/MXC), MPSS (CX/MSS)
and WPSS (CX/MX) power up through them.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
