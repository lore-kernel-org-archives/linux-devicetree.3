Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805496;
	b=qtv21Wozix/2UNnRR2BelM6JVeI9M/1r7XMnS5QtT9UW+FgR+y+MrbyrG2z0vzgckkcd
	 riwxiMj3VMjPo1xUAnugLGs6uC93GU2rHAnIPertF1j/JtU3QlsXpGxc8pH711Gh1kCu7
	 ywGCCkLWnUfYBo5KiHa627OlYG6LekF3N0NjDPUj/MQdzZLWlbPv/+ZR91fY+hGHciz9V
	 Z8Szm+uDaGUmk27+AedlF1AsHqFJ4BIesw8aufVB77LxGi3orl2tXBWCScdf3dKhF3Ses
	 ddQ7aVBaFXO10cb/j7MZzg41GdNPuQZjjPw7BayCw9cJ+LcRstcmi7IbcnCc8qLm2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
	b=JTDnXMMfen334RvpoLijPnRMNx/BltkAk5f12v2aP5QwUZc8Eun1B3U5TfFdpep4Epl7
	 //0O045YXFFL/CbejA3rqBfrW7GGAF3+d/gdQpKmfJptMoUDg8oiwibuG6sCgSPJCOGQT
	 hnmwCYUU83NEXH4KgLfW3ewy7HGVdeRuOI/FMU70qzDy46X75Kg1PewEy8/xfGlXWAkFu
	 TxT9gxbB1akdfLfLMObXlNtC8w20ofIv//ptvhTDiGYGiy37H0ZoJk72+vBN7PcSTj9fr
	 DyXfq6Z0YlaObptXAm89XXZPfUqLQt1Y/6U71f2TbxrhaIpKWL7Wye9s7SujeK0m/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2AC606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0464dd6b6so4450545ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805496; x=1797410296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=0NJptmZsHFRA2TqPDEI3T1atDzT8ZoK2Zafp5c9YVOZXBKoywPQM0WXUJIG7e+WN5S
         NBasAyIQ9nfL7jex8hbS5h4GoSoHWkuBZbn7Ks68d+l/9o9uxIWPy++kzgQx+6c/2ii8
         Jywx7M3GRiKy0MEq8lIEQXNva6X8l5fKTwmL8YueiPeeIMzKJaB2FX9WqHstvvbrEwaG
         IKNvaPI7nxQbNKIFsVwCvkEs9irnsOuylkEdzC9YpcEGVfu7tihuJfV5NmKZQFnghVkc
         HypKWZNInRsB5kBxhIUC46b4a574/Kr+nNgV3HRV7UWmEwgFiH5Zp2FpEbk0dYOlld0e
         E6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805496; x=1797410296;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=gc22jRyTk61V2uTZmF6KJ1yv5oqIt4GP95p0d91Gf22djzAgM7HrvuxINr18nQt4yH
         oiJOd2GIqadnIjb/i8R9o4MJEcIzoHC/3L6CghdI2ksx6pt0/t6toJnRe9vKGyl59xZn
         Q5rudqaytJ9e+f8pMO+/qd3Vby3OcDo7r+I8N2rChRpMDmqY7eblGOWBtWeHNQWhQ7Wo
         VXP6+dfCCvUQlaShLxYVfzzGgDAaMcMdfAcnOg03i266wo0JlvjxBO0t+WBS06ty901L
         Va+XcA5rl/yB0LeOpADQcm4o/fXLSFxuCCkCUkScnP6PJ+aNLIGt1kZCuv+XWhF+qQ9G
         7gww==
X-Forwarded-Encrypted: i=1; AL+hErGf/If4c0bU/03179UCt9M7bXP9niIibEc0FVhRQNz4I1hc6/kDnD5DUH5xiVs8MSvTnZcFnO+zjL7A@vger.kernel.org
X-Gm-Message-State: AB4q+uHD7pG5SJkq4duF+nxTsWMO+VcPkKvaocl+JPqyU62N7gJkMZte
	Qf0xaQ7RjGVIPGBFfHG3GDawRoC7AKJdt9G3IFPOb6q3fDuTh7kvCLSI
X-Gm-Gg: AZFdTZdDUQU3QhFQviAsEwOLxbzVcx6TGzs5ZrdPvJr9vx1dxKxaeCVaRQ77UEON7/U
	MpXnZfqI04DekoJOPiKh4jERDTilNfGoieGBBlWOhiByIrGa4dADI9R6ng4yE5FJaSiiHXwqLwy
	ar6A74KO9sHqjwu6ZlEr8ghSLmijIsusDux5WRQvA4NSeCwT5iSOGKs/LehfZ1QR5lKCs8LFHxr
	2+Ux2TfOKnGr0UHMleZmLzNeg6fKyBGDJdRggXl7Wul0JhcotcWXE382EIRmUxkpiZMw4BmGQGz
	iz1kNuvBzpHBqD/z0501nOeeqAXZfs5/Sg64YAPFkzfELWooUxrNHNgDMv+GIgNB5yqZ/yX3SFs
	XtaE/eiGe8UAYr+mFH7SHOQcCSlCvKvzzHXz2ZpRjJvElEJ+jQlZ1R2e47J93ThcCFB5UINgQ8E
	1kugkb+LhY4iOVMWEUNd8Eaf+NVNR+ttSTqKKOHSfBiUgcqZGUr8wrmZ9ya6dlzO6xhiayOUXTK
	gbD+VMElDcOv4TgM5wsUFfP/Ioy21sRKhaahzE8WYpw+i+JYOXBz9RViVKzBFjuvvOzhaZurERT
	ooyFfQReEZWEdbrDbOp1wlAEKzjlyAaKmSmOg47KKHPIYlEVknD6s/oSHROH6huGOH9BU8l4KWP
	ccVy9
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f42c5725fdmr18141175ad.28.1796805495582;
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Received: from [192.168.1.81] (cwgw.codeweavers.com. [4.36.164.2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm11739045ad.5.2026.12.09.00.38.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Message-ID: <6fefb016-d6bf-4a4c-a767-7a9333e44a77@gmail.com>
Date: Wed, 9 Dec 2026 16:38:06 +0800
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
To: chris.obbard@oss.qualcomm.com
Cc: abelvesa@kernel.org, andersson@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, konrad.dybcio@oss.qualcomm.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, robh@kernel.org,
 srinivas.kandagatla@oss.qualcomm.com
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Content-Language: en-US
From: Kaipeng Zeng <kaipeng94@gmail.com>
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Christopher,

I have tested dropping the serial stdout-path from the Acer Swift Go Pro AI
(SFA14-11).
The device has no user-accessible UART, and I can't see any issues after
removing the node.
Without removing stdout-path, booting with init=/bin/sh leaves the console
unusable on the panel, and removing it fixes that.

Feel free to let me know if you need any other tests, or if I should
send a separate patch for x1e78100-acer-sfa14-11.dts.

