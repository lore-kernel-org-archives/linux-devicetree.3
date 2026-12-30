Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622224;
	b=KdSg9BirFY012RvRpHlpm23rQdLKcHrONshm3I0kakLYuxLIT0rCniUe422BZzth60iK
	 UPeoJvYJO7QqUAA+kNf+IA94ozHQxuuqItNv/hZ2Ekkt9zYNFAj12VLSg9kR2cZjfAwUj
	 i03nHfUB6/4H4g4DxkvISDIDZyE9oaDgy1lRdTAUgJ1GFhxT192xPW94Pcz/0q0SLKJLI
	 ChLUelH62K5FpuzCAQTnVTg/DI8a33LyJFHV8ZyQLr5fg6xAM2JgkZ7lCelsouvtXguRt
	 wwmoTtipU/E/daY2+/ps1dLDyFDcYCkRAdihvwhVOjmZg38sQhaREXtfTmAXt5JzktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=OAwp3TL2YVsenT/2iq+GmDYvLXesR1c0s1JiSUnoIvfcK/LlcCpl+FVjL794vbqvhcMU
	 cJ6nZsp8ZLssXypI5PZ2XgY7N8WS/9xCRR3kJY2aLMhf6lpOoLsi9jdUHKc762Eyhzb2H
	 KqrQ0d40wL8qhGsjidBj8uFrRILmc0N0WhQie1bMPgHofU6YqcKgiagt+LUVkD1dzYqya
	 pSdH+B4zq6yJo1yvmd0LdcO9o5wCCpdDDUIfk4QIOuIYripobq4eOX1ratE5T2jy16lue
	 FHie4ttKBW6tYNATGj4bQ1U6BAH+t8x0SkJdNiBLqZYpoBhpCu1SY2XpwO+Zqp0iC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6958F606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6958F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-LoM9E6rfNtOyR3bPF00Fpg-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: LoM9E6rfNtOyR3bPF00Fpg-1
X-Mimecast-MFC-AGG-ID: LoM9E6rfNtOyR3bPF00Fpg_1798622220
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso5144995b3a.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622220; x=1799227020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=rsxOTa69PBS+t4NPAqb+4/ThLehv7JShPyx97jKqpq4lIDcefggrfgitDsuKtyYmMV
         Yo/JQ2ilNSTG/CkwhAxEnmlS4CK/G6LMQ8TT0GeGIYCIMUPiYeZ9ua7tTzcB+PRgSVMd
         tCzHHIrvQgC+J9TKsUeK8g7eQ2VrK0TSwXMwQ8QeDLnVtR+5FPXhYKeY3hTOZCpZLojZ
         kB2jlL596Sy30xEMHWCRCG/+EinTt6DOIVL+Rgtn0lEq+fCobtNrf3Ty3/5JcABd6rvB
         ZqubcmIzb7PMfLPdG6+m1tOsnu1479+L7UwgmdKH8xv1kLKxWAwGTRskQiEK3i9RrTeH
         cxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=oJAR6FCIh/R/UHuhpNHcD6Lr9fcdk+0M5lhYneqYTgDoCSdNj+DnbMtKXBxE4OTngN
         lifuh4sJ7w7jStpYTcTXT7paBVl7bBdpCtWAQtNBVFNvIDDTVDDKxWR72l9DScSaMhn5
         fC4fcLlKplu0FQIHuW422QZZ2FIZZLQ35CPtj5/HWTdnEDn71sl6USqvCyOMjs7Hf3M1
         K4rnxl2zwTbRHQ+ZvKjBceBXsZrW/oMw0jZHnQM4Jxt3CikwTFa/F+dvvOi4sq7iQidr
         CJ5eCDAX2zvxHxE+vpM+FjFkt2hBONiQ4uQIuPIqsovHn9F2DI86PszaSNicgW2RraEI
         R1eQ==
X-Forwarded-Encrypted: i=1; AL+hErFGJ1DUSc3xRvUQrucNvlsBMF4d7M+mysqNnUT4IHhCZsBLxfl0YfBeMCD5u+oNW7FM4KcJmt3I9DqX@vger.kernel.org
X-Gm-Message-State: AB4q+uGfJX/mSo36SUfTBzLXEmMFPa3DZXCyXAGUj+VmxeWk6TJmJjqE
	lx9Z/OIU10T8bb8lkp/R0VfmRvBTP2qOUiKS1/EFtM1hCppHgsj1caw8RI+zTbnJkPPDbSDsZy2
	LwoTvunP+dAeoFk8XIg7rtlONGff13xzzfZ/fd27hhPL74UXqfNl4yqJrUont7wQ=
X-Gm-Gg: AZFdTZfynFORgjKYRYVozTNrLFINEWIvcGKZKG8XqBETq5Iv/iCSf6/IjMR2h3PRW5A
	V3GlIYLp0hqiuTAwwcSaMyc+ukKxSXUOvySSlckIN6UhLlzb0JH+NHdyKvK8xGw7atMbeTHofOw
	xYp4adtNlBk3EXWB2BYXO0Y0zN38lAAvsRnpuTPUMeAuh07wfz87tVWtmOYSvhN8vcVPbkHq+nf
	Ebu0UbGf4If+35dAOr4m5rdZEsujmVstsJNQRIBdN8Nt5AcWy9uc5gdGSWrTrXoFEgsqHP0OxZ+
	DTN+Gbg2dcT/1AZ2DHO1ZMNHKWMcrrGLpX3j5IvNNp2YKKqMTjY4VeftXiJGnA1wnHA7kUpXA2U
	4DYvW5HgKY3lZLNEDlLn4a6zFu4uXuikCrEvrR+td4eMbXnwcYTeJpL1n4la5XXdXvgjKoayHnf
	lJKoxbMhkapqejvsGyKLsWTPTwdxK2wcIhwJ6oyYqompm7eoPNdwSDmkw=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352704b3a.47.1798622219746;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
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
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya

