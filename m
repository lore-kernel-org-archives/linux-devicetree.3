Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500780;
	b=emFLjUh8odyJlKoDdC+xCRz3DzWn+9X7WgDnDTCPQrKJxoyQoyUkB0RiBhyA8f+k0nG6
	 gZ4iputDuN4GtsOMO0yp8VyJq6QRCcMM1dxbcirp5nuZtvhEyJfNRR8SrQ38fBD0vFVns
	 /RO4Jpmh46FjK6k/tg2PA01VGkgFBPbq6VmgOudo0k/OaWULAYzHCfOhGayUsyFh0251W
	 tfLYN+T2TifdAPiAUfEUIUgsBJURhkK9FoNBj2gPze+tHLDjKne8fjMNCyZXyUqkTpR10
	 4vIvGLUfiVrmec/5Uzv1q5aoHg9aahDpmZZWvpQQP4fM6QruHN0tBhz0KCw0qRMcYTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
	b=A8yDcP45S5Q0HW3kLiiR3lFdOqILOcvsqOIGFoCsN6VhHHhMIVKp7D/Z7duGYtowMmHS
	 +boKluBiEGwSKDlFj+9pcGdEyhPw/OLrjAdtzUKK/wSqJbOc11KZtER8cMgh5e/Mytqmc
	 ztq1IgFfl+RGQjKeKDkMusMuH2X7SwxATOcCc8uat5F38ytoXoZ9Fs022per57G+q6kGj
	 ZoOrMTxAAWQTYJy8Ta1gF9n0boiQz+JcDGX9wYi4IFLs0qQfvNefyW4agZPDWTq7WIMta
	 wLY+HOL5mviAsQYCPjEAsZvNXiJTlDM2+52zRB1A9oMXhBOhc4UYz3rHwJLnXIUvvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEED0606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEED0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so42092395e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 15:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798500778; x=1799105578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=eFP9VMbcKEtYBM0gHUkKtoYNYpB8wBtYPeQJt2+VRUFQnR8A7KN63WP4P4V4+WpAiC
         u87jloEcRfN9E5pgU2oU3XNG6OkJmHJydcZ7mWl6ABx2VaOPlbMxPa6BEOIslVJ2jcX3
         WUt+rDX9nAosy3kCAx0IRveRCUZNExXIqsMunLSRXfZ91T0Sh2xZBHROZdjMwQ5cBxpY
         mk+xEypL/Q1vOLYKTxM49bm6u/mpar95YC67l0AHPPT4/CfVpQmEhYX/+cnecalfbwwu
         59Fc91MbtEzE8pLQWQv5oi6sLnVgH+nVmOMXH/AU9AEwuf7SX6OHndQU/QkGMBW34qER
         sT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500778; x=1799105578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=MJxbrP5KQYkyctBh/BLoWDnEG0rJO8e5lNAzDgP6r/+nUAgk3qGNG5pSHZkrfnP/Ad
         m9nd5yK6d9IWOn+BZDo21D4BKZA/1PgsJMnfkfD0vEPEUukLZmIHfYqqlYLrFEXJVYCI
         c3AArpUruf3ZvuhtFOd2zI2G1kqYIT4YeTKatesK54P0JCHOfB9IFJvUYo+SccobOZ+5
         c/arZ1Kt4I48tfjPv2/CQgPhbLp5eDY29LEn7IYA/D5k40hr4tJgorW35sAO5FfPrqMb
         3R/4/IEpCcyf7uBO1EjIYq4l++b1wfDcVZaROzEucmgRrQYlNf34tPFODjm/LOgZ1aDw
         afqQ==
X-Forwarded-Encrypted: i=1; AL+hErFfJvmDSUlMXJEtfWZw3KUb+9IZkPg180ljiHcNQbeIKuDCVCscTQcFXWYXpgc/1RBjltkbvIPqRdEG@vger.kernel.org
X-Gm-Message-State: AB4q+uHBiMnkuBeVlNFCs0t0NQMB83QvzexDaH4SBcurKEVh3HexYXD9
	onoiSeWaaG0tJLZ10K75WH2VIP42q8bHrYFnU64lJ8R+v1GP4FQb2hFmGzyZ+5Dl2NnZeAND5iy
	QvI8Yrzg=
X-Gm-Gg: AZFdTZfqvX1zMHdJV7eQ9trRgMdjSCyJA6awK6rIt3cFK6h4Uok+hq7Yb3gLZUMqxuo
	jmZybU0EKVaQM6fOzjbSjTXzu5GD18XChk2uNM+bklhr46fR52CR11S40fxuwi+bMElvke1vAWR
	Gyzfwy/7v8TVzimCMFuo33UN52tTAojGqpemcg9cbP0RAB9Tsqg0CG0SHIy6uTdqaZUW7PJ1Clr
	F+OlWAVcE9r9oOYxCIFV+qd6qWejUqRvMYSbwz0oXxHjr3lcq71lhDzpMy49FXs18PvpqQc3YXq
	DPxyb2pXq2fk0FlIPwT+jvJc9flMn1wioQGM6KXk7o6YTJPC779Y7gUmj8JRoBI4944oCB49mYT
	yQYePc/eU/yfV5LmE+4IGgzN5xZ4wxW314Jf+aTCqicqJwzwsAWE91oM3j2zBHIR3bdZGSLulyO
	bdxKHq40hVbhlKCgHc0eh8pMxXVPhqg/8I5bk/euZqhpdZoX43HBF/jBC8crgXU7XPe/QDO6PcY
	kXBqrVg6WL3jvS46uxiE9CS2aX/BchH0sK3GjTAQvN5tYllzd6RqtskjCNMVQYrYkFYjxFJvSDV
	JYfcaqakjUFh8FvRV27n2epVQRfr4mHqsJa2LFKA0C6uEX96StYglD/q6CokHjE=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr317016025e9.10.1798500778245;
        Mon, 28 Dec 2026 15:32:58 -0800 (PST)
Received: from [192.168.0.167] ([64.43.135.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm621776315e9.12.2026.12.28.15.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:32:57 -0800 (PST)
Message-ID: <e25f1d8f-5179-48db-8c45-78225f4d8a31@linaro.org>
Date: Mon, 28 Dec 2026 23:32:55 +0000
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
Subject: Re: [PATCH 2/3] usb: typec: qcom-pmic-typec: support waking system
 from USB events
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/12/2026 09:59, Rakesh Kota wrote:
> The Type-C port IRQs (VBUS change, CC state change, attach/detach,
> etc.) are requested without ever being marked as wakeup sources, so
> connecting or disconnecting a USB cable cannot wake the system from
> s2idle suspend.
> 
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
