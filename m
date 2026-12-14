Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265966;
	b=mKSrp0dWumJrTSYBhK9bNealm5d8sVnwA2fZf5jkxpHwWNwoSuzq5ruoR9cov6I3mnGz
	 UEdEK18EfXLOE4yGiuSGehIMXjdcnfkL6eEhzwA77uVih0ZE4rmaPiB0NuzNPbp+lAvFf
	 QP2yFJMchdJpss03poHGWpZM3o+SCx5LMXrlNADnEaWTrC45PMRZcpMVqoxBGEEKGyGhs
	 /TK/cY5NB6g8uZUETYbvetkL41ba2PZ/0FdKelF22wwLTcpG6Y2FP4X2xUsfHLxAP4z8i
	 lN9s/npdTJzBqN3UJRMwBF2EBDUKpS78DdBOOMYAdxH7C3DkiZkLz3i4Mm5Ko+bYErw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
	b=JaQwWTL9V8QeQD/za03U4YKgYg67St9EYdMDmZ7Lp2qRwIb1acCs2CiJtCPB8Zw04Ltr
	 RTg02LF6biFnQtj/I0lAWj6QUuTOvvuNAmZqoe5HaQLuRxSdEyJHfZTGsqXCylarK1gFR
	 7Lfufqj2cZ7rQyx0GfbBF1pF9GFHZoAHqjnm/xwnmMVlAJ9zi2bQ6f9uU2n1bZkLkgfCI
	 Hix5gq1ors7C3UlxiGC1ew5N0vAWrCwq8ApG+Gr1K+mCYSQBEiAkjbSfCKBY+hdvobk19
	 Yny66G0/8thJI4wTlc45QoKoHHmq6qLaDLhxIj39OQT/U9j7kwNhGRN4zw58MSBZPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0A0606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso23781491cf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265965; x=1797870765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=aAQ76mwRPnQ77+Hu4jm7MKfuk9zzksZY48vZR0m/kLPjmarFZ3wKkFDK2/ReGYtL2r
         2j9WfDI+K1YG6hsSJa9dxt8XmP+9mBB6lIFZtmgw8KhQk2gYXxEFZ12RmkDt/4y3r+Fu
         VDYK5plBrokvFMYwP7CIvloMC8YwOlPxV4mvCflKZAaVDhxWdL7lHDPT/6t8mQ/QXZxM
         TqnOQuhS6GfnN7BjaYzK7aqyd3cEkrrLhVPXfAJMceufu22tAJSmA9pYLsr1NUlvHTwn
         2wdlCHyhkivpmV5O0kvaC9wb83GW3v6IkOkZPzdUkH9PxYSS7q7Lx0jZ7lSUbKcQT4W6
         BpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265965; x=1797870765;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=q+989zmLlrOtcrHDbaZRZ4SmYI0oLX+ItATPT3AjtM/ugDLe+HA+U+vkpJh+huhym/
         MrlPQLMe6mwgQY2YqbOGVa/BTd3XsbPHSuu0MBHKpo1o2Guw6XE801fl3EVbxOqPRNQn
         89xmKXzaJJ/cNkb0ckFVgpi/GXhneMj46Cs+NQZYMTsbXxE/tIpJ2+pSgrvmaUU7G7fl
         Kj23V+xJ4Ek8SXUde2rrMYW0ajCU2a5rjHPJW2SLdj8RnvdVZeI+lXSSekbK9IczOiEA
         ywQlufJyB370SmY3GppZsjYfZOrAfUydOIwiYTZZciHVPmaZmPIaY4K3vjP+giUcgllp
         G7/w==
X-Forwarded-Encrypted: i=1; AL+hErEyuJf9EeCApbwCWogxR4VuKtKDk+Q0RxQb4jdMmwuJdfbuE/Id2DyIDjjHc85uOr1Q8gHd716qXiyk@vger.kernel.org
X-Gm-Message-State: APuU4Z97YdI2ujpk4jJSlQU5VaBUBAt2gFMkNEHLShUJ0vx8kUPRY33d
	P1XXjniG8LlpSua8fg42magW0LuUS+ixTKZXleHEqGdjIr5R7GLhcuDf
X-Gm-Gg: AZFdTZf5IV9tKU9TZtnMJJif9RaCiilT9cxpTQJ5R8U2P77eHcVx6tJIjYbV4Ly70km
	k3qPY6qr9qtHXhT+LWQiyA/9nP/1ZUk5zLoLqGPYbMavzuysrHwEM8nuAUbziuuGqUsqqkzDYWB
	e/HL8nKwEVQwmK9mR/S9u0dQoRduBkT13g5veV4PetOTmH1nqHmpRKoiU+XmKRA9pWqUCJCutDj
	V8d1rbhFFMn8G0lOaPW/NvPAics/y8cq4BmD1XUW+23yaqIVKqQqYh3gyj0sAlSIUmZnfpyiUNE
	/OVF/IH5GC2/zoLCYquPQjoRX5VdwHjD3LRVplTmVfGZ8jkY33hTnCJ3M3RTXClaLFLjeGNdXHy
	DKr7E+4j6WehaNlQsLcPxWQx+Fyj9gaP40tyYAntHtekE9sad28V6YshKs4ZzWQLk199vaHc8Km
	UFHwYzbat9bDz9IGQFxBvhqIq4WFQ1MG39XYHkiPoatnAWdncmP8teFAXj7NuuaOGSJ9s4iyl8N
	+m5Q6A2Gmihkjtd5A4DjI3PDw/4Q3fuFYhAv9q2vWTXsVYBYu2DcrJ8Yc/VMFFMQK2f3ZlX/Mym
	xzkZ2xLeCb+0OrTMc1hXV6yGos8NJ2q0ickiv4NNyKrQMX/M3ItDj6DrEPIaZbw2C7VC484ZR57
	iOOeB3I5Kydy0IyGGu4g1Ja2bSH+DSsD7UTKU8WYcrWoinH5bepOJ
X-Received: by 2002:ac8:5746:0:b0:536:6946:748c with SMTP id d75a77b69052e-55eab5b3a59mr130029391cf.53.1797265965128;
        Mon, 14 Dec 2026 08:32:45 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e19c9sm44627241cf.2.2026.12.14.08.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:32:44 -0800 (PST)
Message-ID: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
Date: Mon, 14 Dec 2026 11:32:42 -0500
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
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrote:
>> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
>> accelerometer. The driver currently supports acceleration, temperature,
>> a mount matrix, and selectable range and output data rate via direct
>> reads.
> 
> Why a brand new driver?
> 

Hi Andy,

I considered implementing BMA5 in one of the other existing drivers but
none of them seemed a good fit. BMA400 samples are 12-bit and the data
and configuration registers differ (BMA5 samples are 16-bit).
BMA5 also suspends through a separate command register.

BMA088's accelerometer is closest but the data, configuration, and
power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).

Folding BMA5 into one of the existing drivers would need separate read,
configuration, and power paths, which wouldn't share much with the
existing code. If you had a different driver in mind that we could fold
BMA5 support into, I am happy to explore the option.

Thanks,
Haipeng
