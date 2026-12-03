Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324935;
	b=z24ZrrtSSJ10y9ZFaP/3U/xVCILLj4poeyDfBe64+N6ZTV+aI+PknB8lCmzXWO5LHR+Z
	 WHVwTQSQmzIvwwjQ/f8aK+YKSofioCQUGl8EIS8QGwhhYirq8Nc1YOA0YXXj6PVOs4PMN
	 hs1dJu8aNsguP7y3SnypBB2aWmFVOZXCFIcXUB5q6Vtc9qCjekWFFnyiv5tbUTKuTus+r
	 XjxVuJv1ki81ITZg8qYdhiJB/ZvnTefTv2T/2XvEggxwrFByQE7Os5/7syh4yCDnQyn6r
	 T5x8fBYx6LV9pl0yoZeFcVm7FMMCBecwgj8Cj//DMxvGnbrAhUUoXPlV8GiEu/20zDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324935;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xR9X3qIiYwZYVgUL5Vkv7wJylzX2QWSwA4+uDRAQ3h8=;
	b=DlE9mC/U7fv1klVEknWkxHtayZo1KYZoLcnXMwEreyRnHxK5tcVZuZ1S48M0YgFFkADi
	 FOs5d9qv+lScSIrQWKlEV+M06nmhVKyv/HpY4jHrQF/+25rKI5movMn3Cf+IOwvhkQL1X
	 hpExuuRYodlOLTePkLH7GQlJWmYEsY3gZiKChkqPmkLyWoEObRirsyh8aj2FvY0I2OmWo
	 n3159AUKH5f9QtBuMbaK/TDg4RMba6cI6Pfll0diPjeE4nUEYzu1eZAPAIvqRb8WEcJ25
	 sIE7K0QlGPCrm7GLTOta0zqudwCLZ3jo3i9/SSFjIR3iRmxIZDRJIjShdC7WrqLyzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=et7ewzYU;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C280F606A6AF
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C280F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=et7ewzYU
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Hfj3tcx99gJ/0udvILUCZhx62sSM2d1Ex8KEUs9Ir5w=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796324932; v=1; x=1796929732;
 b=et7ewzYU4nqGwWrR7jaxgh7ptWVR1ji8B8qvHTLqfyBlQlhJKHNVt+HArc7F//3FpkspnLzl
 ZDsdEctdt7w66FImlZcSVxts+blXEWZng/vao+/Z9UsFlUgfSiJzkF1hm3kVc+1nF4jsRv5EvoJ
 FiTHTf64brcimgV7vq6Xxd15CAIyMZvPTxGFKFt+ZRitdsW6kxQwft5fBArp0B1b/cAWdLnkpLE
 8c1qRuLJnmUKM8ywEJoi5ptnkQfL+SpwPb3hglzsZlKigCGpgRMA6v3L8D1ody8VLBlHnBx78Ea
 2/WxGGy9Y569krrO/YPdPD8BCIiXMpLgcyJv/eDqOWHww==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fe75eafff5b9c17a;
	Thu, 03 Dec 2026 19:08:52 +0000
X-Mizu-Trace-ID: fe75eafff5b9c17a
X-Migadu-Flow: FLOW_OUT
Message-ID: <17452920-b9d5-42f2-bf92-6f4c0b9ad147@nura.eco>
Date: Thu, 3 Dec 2026 12:08:47 -0700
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
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
To: Lee Jones <lee@kernel.org>, sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nikita Travkin <nikitos.tr@gmail.com>,
 Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Nikita Travkin <nikita@trvn.ru>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
Content-Language: en-US
From: Paul Sajna <sajattack@nura.eco>
In-Reply-To: <179622740097.84330.8400831410006108725@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 9:50 AM, Lee Jones wrote:

> Why move regulator_bulk_disable() after aw2013_probe_dt()?  If a default
> LED trigger activates during devm_led_classdev_register_ext() inside
> aw2013_probe_dt(), aw2013_chip_enable() will enable the regulators a
> second time and then disabling them here will leave the regulator
> enable count out of sync with 'chip->enabled' or cut power to an active
> LED when the last reference is dropped.

I needed the regulators to be active during the probe call for the 
register write to set the max current.

