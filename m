Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622726;
	b=r/naW2Zlbir6pfPg49IH2e+KRdbdr6b/+c0nuwK3hOOiPGfFoXalcMSmQ1XXOj/EMbOb
	 1zIZ0rJxmga1ottC5NTE/8yB1iUCW9xgK+e9BM8vxa9/EuORVAQAXvtWowXyp0m84kE4s
	 RS44g+SXfA3v5acNtH55SZGX6mwB1L9TVWniCCXNMTIFnQQHBNFJ6s+BApWyQ1fP5kOhu
	 09L0eCk18hdDufHykC2R6CtiP3iTX9D6JS7LycUo6AhgVyk/5dUUbQg2cvwHbAlriMBpB
	 3DsRzBBYhMJEZmriccWRnPsqyk/08XCBAq4QhTi9t2Ivbm6AEbBj6Whruvj3znR2JZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=DoFZceksjJjv4smTYvANQmmmXzWV1Ae9IqykZGzhDuWF1Au/69pHzyDlTXsJkGu0LyH7
	 KmhzspzljnDANzb1xHNoHpGqLILnHg5+495lbhaQJtuRoltnT7WzZ2Z2HlBzyw3dNj1UR
	 AwXaYDI1gpuKgC2WuKYud8U49o8AleWznb6TsDI8dDOhOX4xPwOZHt0cjsTNutuuUiQ2E
	 slBV5NeCKmwLlBKPR919pFNquBDAH7ya98FvhuZ1pwDc4iKCROXiKs5ecUQAUsIyS3eIz
	 ZUWYr0gA2B9bRvlcA8vJMDw6euqLfeMigSjQ5Q/h7ByM5JmeQexB02wn1yysm0REbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DtqMn5Hj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CC2606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CC2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DtqMn5Hj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=DtqMn5HjUmc4VG3cHeKqVs5CYOwzMFQsz5jEnDBhTASOF+cEveTu/GSFhckFrkd3oTcN82
	aZxLQEX5pW6L9UKuup7LgHzfopXhZWxuGBfJk2Hpy9h+A83/zpm/bDtQ2QUqNMtYGnAME/
	3Y6AjAGEWjYVkuW/idIDSNMraKLY5Vg=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-507-R5xQVjJhPLC1rgquCCaqHA-1; Wed, 30 Dec 2026 09:25:23 +0000
X-MC-Unique: R5xQVjJhPLC1rgquCCaqHA-1
X-Mimecast-MFC-AGG-ID: R5xQVjJhPLC1rgquCCaqHA_1798622722
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f747a69ac6so53718385ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622722; x=1799227522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=Dx6jTvMUDYuDHg8fesbnacBJl0R5wdPoQ4RNyQPCI+JSuXol1PlorBkhdc7sC8Odb8
         665Lxz4F5Fmgf4s7AUHLTwtJDw2GpbDsaP1eGnyXZ+MUr+89zfByAAcwxuklx2NxXMZy
         YUVxIn4YMCuJrYcbya81/SnCCnyFj4V9TO/S4HOebikNLTISb7kAwNu+6Wrwh8DvIcE8
         DbLDlVjNBUCXwaFYfzx3ljsBUz20nYq+3ic2QZlbf4g6Q+46zz/m1rJP4Sa4AJQUipsh
         Eohuq2TNX3gKgGwiCS9MDqCl1fd2gCQCyYBTzyTnC31b8bZpV3NKA7EJSgVS4ddPv9Wu
         omvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622722; x=1799227522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=dCgr1RojVKGa7hplQhGqTmgOe7z8qqBUCFWJEi1LYPwrEZRCaANYkocwI43v8nDU3W
         rKmFwOomQgD/oeo3TfijIPkG4vIbBlt80rR/CkiPtlpxW2BD5K0+jTD/90EOhAQ6lZZe
         ldwnUGTwNDxGFWRyQ5ZWs3I3JoDvhqQzgpYt67E+We7HRRgIfgIU8+K/3JQ4lpNXuURC
         jgV6X9lurSlVtFwTk5Yzthv1EKyMCVKb310rN0D1kkSmUhq2jnJbMY3+YeVDO1NcKx8s
         b3pmm5gf+xY/qL2onEATiCGv4Aq99/72MRbYmILIzpX/FbOL5jdyOeQ/9VJ5PvaziK7S
         KuLw==
X-Forwarded-Encrypted: i=1; AL+hErEIc0sUOKzA7Kk8FiQryJlFO3AJ5JFmrUf/jdCgC8jXPCATlNcRKOZQwp03y1ebtNS5MVNcCCJXhpWP@vger.kernel.org
X-Gm-Message-State: AB4q+uFt/8NV9gspk5zN9MKa496nAEICdkK/gDCDdGyDhkz7w1oX6z1/
	5WZUmL8RA8glS8sIE56pfXu0Yib4wiICREaP438YNvoL9+wjrk+9224+PWXiwTG2Db5fVAfI8GL
	XL0FLqNWDB1hrF96IzBFlcLU9oeDjVa7VD0XgYSaNBuz3dhxNStqtnIiPJH4d0iY=
X-Gm-Gg: AZFdTZfX+SzJjCQKwbscQacXhFyw4Wts3y/9xJI0yE7HxaC8uBFBCfxpDjlBZDI1rFz
	ln8CAJck6DRrGcbVQ8+wAP3VgGBlzc58W//fywObrfBmIR889obXAeTwYDUljpHO1yRRol8yHeo
	6PvN9zyR3hvjYpUTaalqnr4O3uhmYGkHe2GMetjf53YJlVe2FDoA7hx3H+pRskFiPEwuMZogPwY
	dmV2Nl1IdzKsDi7dUKYNi4QMMndLJsGkUObE65az709WPN4IxVUu3lTFUxvHnpcs2zDkR1/aFP6
	ZhaQaxlMooUUjIc3UHg+1MZsUtDtuXDKI9tKqXWV81jGfhKumx/+98xbMbHavxEK/6am1HQjIl4
	jY1TzAogauMTCiS/tgWm9dkJkQ6/EQBsp+A0rgH1Kesxd/52WuI69LyucDmvQ+/kPJhqeiP9MQG
	c3G+grnwwoXoQ6Phnn/dsv3DthMQxZQGr3D6eZZrGERpKB/zL3Hooz2QY=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211915ad.10.1798622721857;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211685ad.10.1798622721383;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm151489215ad.5.2026.12.30.01.25.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:20 -0800 (PST)
Message-ID: <12d2b189-5b10-4b5d-9c01-acbbab9f5afb@redhat.com>
Date: Wed, 30 Dec 2026 14:55:10 +0530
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
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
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
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> LUO already logs the number when it boots after a live update, but our
> collector can't rely on kernel logs from every host. Add it as
> incoming/liveupdate_num, next to the incoming state.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
>  Documentation/userspace-api/liveupdate.rst        | 2 ++
>  kernel/liveupdate/luo_core.c                      | 5 +++++
>  kernel/liveupdate/luo_internal.h                  | 2 ++
>  kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
>  5 files changed, 26 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 26f27c94990b..3d222c49d1f7 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -24,6 +24,15 @@ Description:	read only
>  		the underlying KHO handover.
>  Users:		system monitoring
>  
> +What:		/sys/kernel/liveupdate/incoming/liveupdate_num
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		LUO sequence number passed by the previous kernel. Reads 0
> +		if no LUO state was handed over, 1 after the first live
> +		update in a sequence, and increments with each update.
> +Users:		system monitoring
> +
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
>  What:		/sys/kernel/liveupdate/incoming/files/count
>  Date:		Dec 2026
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index d9d7b5f9a39b..1093406743d5 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -50,6 +50,8 @@ Monitoring
>  
>  ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
>  and file retrievals without opening ``/dev/liveupdate``.
> +``incoming/liveupdate_num`` gives the LUO sequence number for the current
> +boot.
>  See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
>  
>  See Also
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 27289ad969d2..1f526b445453 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
>  }
>  late_initcall(luo_late_startup);
>  
> +u64 luo_liveupdate_num(void)
> +{
> +	return luo_global.liveupdate_num;
> +}
> +
>  /* Public Functions */
>  
>  /**
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index d25ea4be76b9..24e488d0614e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -118,6 +118,8 @@ struct luo_incoming {
>  
>  extern struct luo_incoming luo_incoming;
>  
> +u64 luo_liveupdate_num(void);
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index ab3f0f84b49a..a3adb3a7aa5a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t liveupdate_num_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
> +}
> +static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&liveupdate_num_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

